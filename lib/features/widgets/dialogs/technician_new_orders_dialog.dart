import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/data/requests/find_tech_order_by_order_id_params.dart';
import 'package:glasses/domain/domain_locator.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/techpages/realtime/realtime_bloc.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder/widgets/ui_technician_order_package_item.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/shared/utils/toast_utils.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';

class _NewOrdersState {
  final bool isLoading;
  final String? errorKey;
  final List<TechnicianOrderEntity> orders;

  const _NewOrdersState({
    this.isLoading = false,
    this.errorKey,
    this.orders = const [],
  });

  _NewOrdersState copyWith({
    bool? isLoading,
    String? errorKey,
    List<TechnicianOrderEntity>? orders,
  }) =>
      _NewOrdersState(
        isLoading: isLoading ?? this.isLoading,
        errorKey: errorKey,
        orders: orders ?? this.orders,
      );
}

class _NewOrdersCubit extends Cubit<_NewOrdersState> {
  final StorageRepository storage;
  final FindTechnicianOrderByOrderIdUseCase finder;
  bool _loading = false;

  _NewOrdersCubit({
    required this.storage,
    required this.finder,
  }) : super(const _NewOrdersState());

  void removeOrder(String orderId) {
    final newList = List<TechnicianOrderEntity>.from(state.orders)
      ..removeWhere((order) => order.orderId == orderId);
    emit(state.copyWith(orders: newList));
  }

  Future<void> load(List<String> orderIds) async {
    if (_loading) return;
    _loading = true;

    if (orderIds.isEmpty) {
      emit(state.copyWith(isLoading: false, orders: const [], errorKey: null));
      _loading = false;
      return;
    }

    emit(state.copyWith(isLoading: true, errorKey: null, orders: const []));
    try {
      final techId = storage.getProfileId() ?? '';
      if (techId.isEmpty) {
        emit(state.copyWith(isLoading: false, errorKey: 'newOrdersError'));
        _loading = false;
        return;
      }

      final futures = orderIds.map((id) async {
        finder.setParams(FindTechOrderByOrderIdParams(
          technicianId: techId,
          orderId: id,
          status: OrderStatus.ordered,
          limit: 5,
          offsetStart: 0,
          anchor: null,
          maxExtraLoops: 6,
          attachToFirebase: true,
        ));
        return await finder.exec();
      });

      final results = await Future.wait(futures, eagerError: false);
      final list = results.whereType<TechnicianOrderEntity>().toList()
        ..sort((a, b) => b.orderDate.compareTo(a.orderDate));

      emit(state.copyWith(isLoading: false, orders: list, errorKey: null));
    } catch (_) {
      emit(state.copyWith(isLoading: false, errorKey: 'newOrdersError'));
    } finally {
      _loading = false;
    }
  }
}

class TechnicianNewOrdersDialog extends StatelessWidget {
  final RealtimeBloc realtimeBloc;
  final TechnicianOrderBloc orderBloc;

  const TechnicianNewOrdersDialog({
    super.key,
    required this.realtimeBloc,
    required this.orderBloc,
  });

  static Future<T?> show<T>(
    BuildContext context, {
    required RealtimeBloc realtimeBloc,
    required TechnicianOrderBloc orderBloc,
    bool useRootNavigator = false,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: false,
      useRootNavigator: useRootNavigator,
      builder: (_) => TechnicianNewOrdersDialog(
        realtimeBloc: realtimeBloc,
        orderBloc: orderBloc,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxListHeight = MediaQuery.of(context).size.height * 0.55;

    return Dialog(
      backgroundColor: UIColors.white,
      insetAnimationDuration: const Duration(milliseconds: 180),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(UISizes.square.r16),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
      child: BlocProvider<RealtimeBloc>.value(
        value: realtimeBloc,
        child: _DialogBody(
          maxListHeight: maxListHeight,
          realtimeBloc: realtimeBloc,
          orderBloc: orderBloc,
        ),
      ),
    );
  }
}

class _DialogBody extends StatefulWidget {
  final double maxListHeight;
  final RealtimeBloc realtimeBloc;
  final TechnicianOrderBloc orderBloc;

  const _DialogBody({
    required this.maxListHeight,
    required this.realtimeBloc,
    required this.orderBloc,
  });

  @override
  State<_DialogBody> createState() => _DialogBodyState();
}

class _DialogBodyState extends State<_DialogBody>
    with
        TechnicianCancelOngoingOrderDialogDelegate,
        TechnicianCancelOrderFormDialogDelegate {
  late final _NewOrdersCubit _cubit = _NewOrdersCubit(
    storage: domainLocator<StorageRepository>(),
    finder: domainLocator<FindTechnicianOrderByOrderIdUseCase>(),
  );

  @override
  void initState() {
    super.initState();
    _cubit.load(widget.realtimeBloc.state.newOrders.keys.toList());
  }

  @override
  Widget build(BuildContext context) {
    final h = UISizes.height.h44;
    return BlocListener<RealtimeBloc, RealtimeState>(
      listenWhen: (p, c) => p.newOrders != c.newOrders,
      listener: (_, s) => _cubit.load(s.newOrders.keys.toList()),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          UISizes.width.w16,
          UISizes.height.h16,
          UISizes.width.w16,
          UISizes.height.h16,
        ),
        child: BlocBuilder<_NewOrdersCubit, _NewOrdersState>(
          bloc: _cubit,
          builder: (_, state) {
            if (state.isLoading) {
              return LayoutBuilder(
                builder: (_, constraints) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: UISizes.width.w64,
                        height: UISizes.height.h64,
                        child: SvgPicture.asset(UISvgs.warningSvg),
                      ),
                      SizedBox(height: UISizes.height.h8),
                      UIText(
                        title: context.newOrdersTitle,
                        titleSize: UISizes.font.sp18,
                        fontWeight: FontWeight.w700,
                        titleColor: UIColors.title,
                      ),
                      SizedBox(height: UISizes.height.h12),
                      ConstrainedBox(
                        constraints:
                            BoxConstraints(maxHeight: widget.maxListHeight),
                        child: LoadingSkeleton(
                          height: widget.maxListHeight,
                          width: constraints.maxWidth,
                        ),
                      ),
                    ],
                  );
                },
              );
            }

            if (state.errorKey != null) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  UIText(
                    title: context.newOrdersError,
                    titleColor: UIColors.red500,
                    titleSize: UISizes.font.sp14,
                  ),
                  SizedBox(height: UISizes.height.h12),
                  UIFullFillButton(
                    isEnabled: true,
                    onPressed: () => _cubit.load(
                        widget.realtimeBloc.state.newOrders.keys.toList()),
                    style: AppButtonStyle.fulfillPrimaryButtonStyle,
                    child: UIText(
                      title: context.retry,
                      titleColor: UIColors.white,
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              );
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(children: [
                  SizedBox(
                    width: UISizes.width.w64,
                    height: UISizes.height.h64,
                    child: SvgPicture.asset(UISvgs.warningSvg),
                  ),
                  SizedBox(height: UISizes.height.h8),
                  UIText(
                    title: context.newOrdersTitle,
                    titleSize: UISizes.font.sp18,
                    fontWeight: FontWeight.w700,
                    titleColor: UIColors.title,
                  ),
                ]),
                SizedBox(height: UISizes.height.h12),
                UIRichText(
                  title: context.newOrdersCountBanner(state.orders.length),
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w500,
                  titleColor: UIColors.text,
                ),
                SizedBox(height: UISizes.height.h12),
                FlexibleScrollView(
                  maxHeight: widget.maxListHeight,
                  child: Column(
                    children: List.generate(state.orders.length, (idx) {
                      final techOrder = state.orders[idx];
                      final expirationTime =
                          widget.realtimeBloc.state.newOrders[techOrder.id];
                      return Padding(
                        padding: EdgeInsets.only(
                            bottom: idx == state.orders.length - 1
                                ? 0
                                : UISizes.height.h12),
                         child: TechnicianOrderItem(
                           entity: techOrder,
                           expirationTime: expirationTime,
                           orderBloc: widget.orderBloc,
                           onItemPressed: () {
                             final root = context.router.root;
                             Navigator.of(context, rootNavigator: false).pop();
                             Future.microtask(() {
                               root.push(TechnicianOrderDetailRoute(
                                 orderId: techOrder.orderId,
                                 technicianOrderId: techOrder.id,
                               ));
                             });
                           },
                           onExpired: () {
                             // Auto-cancel on expiry
                             widget.orderBloc.add(OnCancelOrderRequestEvent(
                               technicianOrderId: techOrder.id,
                               orderId: techOrder.orderId,
                               reason: 'expired',
                               penaltyMoney: 0,
                               note: 'Auto-cancelled due to expiry',
                               onSuccess: () {
                                 _handleOrderAction(context, techOrder.id, isApiCall: false);
                               },
                               onFailure: () {
                                 // Handle failure if needed
                               },
                             ));
                           },
                           onCancel: () {
                             TechnicianCancelOngoingOrderDialog(
                               technicalOrderId: techOrder.id,
                               orderId: techOrder.orderId,
                             )
                               ..initialize(context: context)
                               ..delegate = this
                               ..show();
                           },
                           onConfirm: () {
                             widget.orderBloc.add(
                               OnConfirmOrderRequestEvent(entity: techOrder),
                             );
                             _handleOrderAction(context, techOrder.id);
                           },
                         ),
                      );
                    }),
                  ),
                ),
                SizedBox(height: UISizes.height.h12),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: h,
                        child: UIOutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          isFullWidth: false,
                          style: AppButtonStyle.cancelOutlineButtonStyle,
                          child: UIText(
                            title: context.seeLater,
                            titleColor: UIColors.red500,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: UISizes.width.w12),
                    Expanded(
                      child: SizedBox(
                        height: h,
                        child: UIFullFillButton(
                          isEnabled: state.orders.isNotEmpty,
                          autoFitText: true,
                          isFullWidth: false,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: UISizes.width.w16,
                            vertical: UISizes.height.h12,
                          ),
                          style: AppButtonStyle.fulfillPrimaryButtonStyle,
                          onPressed: () async {
                            final router = context.router;
                            final allIds = widget
                                .realtimeBloc.state.newOrders.keys
                                .toSet();
                            try {
                              if (allIds.isNotEmpty) {
                                await RealtimeNotificationService()
                                    .acknowledgeNotifications(allIds.toList());
                              }
                            } catch (_) {}
                            widget.realtimeBloc.add(
                              RealtimeAcknowledgeEvent(
                                acknowledgedIds: allIds,
                              ),
                            );
                            if (context.mounted) {
                              Navigator.of(context).pop();
                              router.navigate(const TechnicianOrderRoute());
                            }
                          },
                          child: UIText(
                            title: context.viewOrders,
                            titleColor: UIColors.white,
                            titleSize: UISizes.font.sp12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleOrderAction(BuildContext context, String ackId,
      {bool isApiCall = true}) async {
    if (isApiCall) {
      try {
        RealtimeNotificationService().acknowledgeNotifications([ackId]);
      } catch (_) {}
    }

    widget.realtimeBloc.add(RealtimeAcknowledgeEvent(acknowledgedIds: {ackId}));
    _cubit.removeOrder(ackId);

    // Refresh to ensure badge updates
    try {
      final updatedOrders = await RealtimeNotificationService().getCreatedNotifications();
      widget.realtimeBloc.add(RealtimeOrderEvent(newOrders: updatedOrders));
    } catch (_) {}
  }

  @override
  void onRequestCancelOngoingOrder({
    required String technicalOrderId,
    required String orderId,
  }) {
    TechnicianCancelOrderFormDialog(
      technicianOrderId: technicalOrderId,
      orderId: orderId,
    )
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelOrderRequest({
    required String technicianOrderId,
    required String orderId,
    required String reason,
    required int penalty,
    String? note,
  }) {
    widget.orderBloc.add(OnCancelOrderRequestEvent(
      technicianOrderId: technicianOrderId,
      orderId: orderId,
      reason: reason,
      note: note,
      penaltyMoney: penalty,
      onSuccess: () {
        _handleOrderAction(context, orderId);
        if (context.mounted) {
          ToastUtils.show(
            context,
            title: "Cập nhật trạng thái đơn hàng thành công!",
            message:
                "Đã huỷ đơn hàng. Vui lòng kiểm tra lại danh sách đơn hàng!",
            bgColor: UIColors.green300,
            prColor: UIColors.green500,
          );
        }
      },
      onFailure: () {
        if (context.mounted) {
          ToastUtils.show(
            context,
            message:
                "Cập nhật trạng thái đơn hàng thất bại. Vui lòng kiểm tra lại!",
          );
        }
      },
    ));
  }
}

class TechnicianOrderItem extends StatefulWidget {
  final TechnicianOrderEntity entity;
  final VoidCallback? onItemPressed;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final DateTime? expirationTime;
  final VoidCallback? onExpired;
  final TechnicianOrderBloc? orderBloc;

  const TechnicianOrderItem({
    super.key,
    required this.entity,
    this.onItemPressed,
    this.onCancel,
    this.onConfirm,
    this.expirationTime,
    this.onExpired,
    this.orderBloc,
  });

  @override
  State<TechnicianOrderItem> createState() => _TechnicianOrderItemState();
}

class _TechnicianOrderItemState extends State<TechnicianOrderItem> {
  Timer? _timer;
  Duration? _remainingTime;
  bool _isExpired = false;
  bool _expiredCalled = false;

  @override
  void initState() {
    super.initState();
    if (widget.expirationTime != null) {
      _remainingTime = widget.expirationTime!.difference(DateTime.now());
      if (_remainingTime!.isNegative || _remainingTime == Duration.zero) {
        _remainingTime = Duration.zero;
        _isExpired = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !_expiredCalled) {
            _expiredCalled = true;
            widget.onExpired?.call();
          }
        });
      } else {
        _startTimer();
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final newRemaining = widget.expirationTime!.difference(now);

      if (newRemaining.isNegative || newRemaining.inSeconds <= 0) {
        if (mounted) {
          setState(() {
            _remainingTime = Duration.zero;
            _isExpired = true;
            _timer?.cancel();
          });
          if (!_expiredCalled) {
            _expiredCalled = true;
            widget.onExpired?.call();
          }
        } else {
          _timer?.cancel();
        }
      } else {
        if (mounted) {
          setState(() {
            _remainingTime = newRemaining;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    if (widget.entity.type == CartType.package) {
      return GestureDetector(
        onTap: widget.onItemPressed,
        child: Container(
          decoration: BoxDecoration(
            color: UIColors.white,
            boxShadow: [
              BoxShadow(
                color: UIColors.black.withOpacity(0.04),
                blurRadius: UISizes.square.r12,
              ),
            ],
            borderRadius: BorderRadius.circular(UISizes.square.r12),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(UISizes.square.r12),
                    decoration: BoxDecoration(color: UIColors.primary),
                    child: Row(
                      children: [
                        Expanded(
                          child: UIText(
                            title: widget.entity.title.toUpperCase(),
                            titleColor: UIColors.white,
                            fontWeight: FontWeight.w600,
                            titleSize: UISizes.font.sp16,
                          ),
                        ),
                        if (widget.expirationTime == null)
                          GestureDetector(
                            onTap: widget.onItemPressed,
                            child: Row(
                              children: [
                                UIText(
                                  title: context.takeReview,
                                  titleColor: UIColors.white,
                                  fontWeight: FontWeight.w500,
                                  titleSize: UISizes.font.sp14,
                                ),
                                SizedBox(width: UISizes.square.r8),
                                SvgPicture.asset(UISvgs.editSvg),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  ListView.separated(
                    padding: EdgeInsets.zero,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (_, idx) {
                      final service = widget.entity.services!.elementAt(idx);
                      return ListView.separated(
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (_, jdx) {
                          return Padding(
                            padding: EdgeInsets.all(UISizes.square.r12),
                             child: UITechnicianOrderPackageItem(
                               order: widget.entity,
                               package: service,
                               option: service.serviceTypes.elementAt(jdx),
                               address: widget.entity.address,
                               expirationTime: widget.expirationTime,
                               onExpired: widget.onExpired,
                             ),
                          );
                        },
                        separatorBuilder: (_, __) => Divider(
                          color: UIColors.enableBorder,
                          height: UISizes.height.h1,
                        ),
                        itemCount: service.serviceTypes.length,
                      );
                    },
                    separatorBuilder: (_, __) => Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    itemCount: widget.entity.services?.length ?? 0,
                  ),
                  if (widget.entity.status == OrderStatus.ordered) ...[
                    Divider(
                      color: UIColors.enableBorder,
                      height: UISizes.height.h1,
                    ),
                    Padding(
                      padding: EdgeInsets.all(UISizes.square.r12),
                      child: Column(
                        children: [
                          if (_remainingTime != null &&
                              _remainingTime!.inSeconds > 0) ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                UIText(
                                  title: '${context.remainingTime}: ',
                                  titleColor: UIColors.text,
                                  titleSize: UISizes.font.sp12,
                                ),
                                UIText(
                                  title: _formatDuration(_remainingTime!),
                                  titleColor: UIColors.text,
                                  titleSize: UISizes.font.sp12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ],
                            ),
                            SizedBox(height: UISizes.height.h12),
                          ],
                          Row(
                            children: [
                              Expanded(
                                child: UIOutlinedButton(
                                  onPressed:
                                      _isExpired ? null : widget.onCancel,
                                  style:
                                      AppButtonStyle.cancelOutlineButtonStyle,
                                  isFullWidth: true,
                                  child: UIText(
                                    title: context.cancelOrder,
                                    titleColor: UIColors.red500,
                                    titleSize: UISizes.font.sp12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              SizedBox(width: UISizes.width.w16),
                              Expanded(
                                child: UIOutlinedButton(
                                  onPressed:
                                      _isExpired ? null : widget.onConfirm,
                                  style:
                                      AppButtonStyle.primaryOutlineButtonStyle,
                                  isFullWidth: true,
                                  child: UIText(
                                    title: context.confirm,
                                    titleColor: UIColors.primary,
                                    titleSize: UISizes.font.sp12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ]
                ],
              )
            ],
          ),
        ),
      );
    }

    return Container();
  }
}
