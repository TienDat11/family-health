part of 'dialogs.dart';

class _NewOrdersState {
  final bool isLoading;
  final String? errorKey;
  final List<OrderEntity> orders;

  const _NewOrdersState({
    this.isLoading = false,
    this.errorKey,
    this.orders = const [],
  });

  _NewOrdersState copyWith({
    bool? isLoading,
    String? errorKey,
    List<OrderEntity>? orders,
  }) =>
      _NewOrdersState(
        isLoading: isLoading ?? this.isLoading,
        errorKey: errorKey,
        orders: orders ?? this.orders,
      );
}

class _NewOrdersCubit extends Cubit<_NewOrdersState> {
  final Future<OrderEntity> Function(String id) loadOrderById;
  bool _loading = false;

  _NewOrdersCubit({required this.loadOrderById})
      : super(const _NewOrdersState());

  Future<void> load(List<String> ids) async {
    if (_loading) return;
    _loading = true;

    if (ids.isEmpty) {
      emit(state.copyWith(isLoading: false, orders: const [], errorKey: null));
      _loading = false;
      return;
    }

    emit(state.copyWith(isLoading: true, errorKey: null, orders: const []));
    try {
      final result =
          await Future.wait(ids.map(loadOrderById), eagerError: false);

      final map = <String, OrderEntity>{};
      for (final o in result) {
        map[o.id] = o;
      }
      final list = map.values.toList()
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

  const TechnicianNewOrdersDialog({
    super.key,
    required this.realtimeBloc,
  });

  static Future<T?> show<T>(
    BuildContext context, {
    required RealtimeBloc realtimeBloc,
    bool useRootNavigator = false,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: false,
      useRootNavigator: useRootNavigator,
      builder: (_) => TechnicianNewOrdersDialog(realtimeBloc: realtimeBloc),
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
        ),
      ),
    );
  }
}

class _DialogBody extends StatefulWidget {
  final double maxListHeight;
  final RealtimeBloc realtimeBloc;

  const _DialogBody({
    required this.maxListHeight,
    required this.realtimeBloc,
  });

  @override
  State<_DialogBody> createState() => _DialogBodyState();
}

class _DialogBodyState extends State<_DialogBody> {
  late final _NewOrdersCubit _cubit = _NewOrdersCubit(
    loadOrderById: (id) async {
      final uc = domainLocator<FetchOrderDetailUseCase>()..setParams(id);
      return await uc.exec();
    },
  );

  @override
  void initState() {
    super.initState();
    _cubit.load(widget.realtimeBloc.state.orderIds);
  }

  @override
  Widget build(BuildContext context) {
    final h = UISizes.height.h44;
    return BlocListener<RealtimeBloc, RealtimeState>(
      listenWhen: (p, c) => p.orderIds != c.orderIds,
      listener: (_, s) => _cubit.load(s.orderIds),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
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
                      onPressed: () =>
                          _cubit.load(widget.realtimeBloc.state.orderIds),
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
                  Column(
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
                    ],
                  ),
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
                      children: [
                        ...List.generate(state.orders.length, (idx) {
                          final order = state.orders[idx];
                          final techOrder = order.toTechnicianOrder();
                          final ackId = order.id;
                          return Padding(
                            padding: EdgeInsets.only(
                                bottom: idx == state.orders.length - 1
                                    ? 0
                                    : UISizes.height.h12),
                            child: TechnicianOrderItem(
                              entity: techOrder,
                              onItemPressed: () {},
                              onCancel: () {
                                final bloc =
                                    featureLocator.get<TechnicianOrderBloc>();
                                bloc.add(
                                  OnCancelOrderRequestEvent(
                                    technicianOrderId: techOrder.id,
                                    orderId: techOrder.orderId,
                                    reason: "KTV từ chối đơn hàng mới",
                                    penaltyMoney: 0,
                                    onSuccess: () {
                                      _ackOneAndRefresh(context, ackId);
                                    },
                                    onFailure: () {
                                      if (context.mounted) {
                                        ToastUtils.show(context,
                                            message:
                                                "Từ chối đơn hàng thất bại.");
                                      }
                                    },
                                  ),
                                );
                              },
                              onConfirm: () {
                                final bloc =
                                    featureLocator.get<TechnicianOrderBloc>();
                                bloc.add(
                                  OnConfirmOrderRequestEvent(entity: techOrder),
                                );
                                _ackOneAndRefresh(context, ackId);
                              },
                            ),
                          );
                        }),
                      ],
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
                            isFullWidth: false, // Expanded đã lo full width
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
                              try {
                                await RealtimeNotificationService()
                                    .acknowledgeNotifications(
                                        widget.realtimeBloc.state.orderIds);
                              } catch (_) {}
                              widget.realtimeBloc.add(
                                RealtimeAcknowledgeEvent(
                                  acknowledgedIds:
                                      widget.realtimeBloc.state.orderIds,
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
      ),
    );
  }

  Future<void> _ackOneAndRefresh(BuildContext context, String ackId) async {
    try {
      await RealtimeNotificationService().acknowledgeNotifications([ackId]);
    } catch (_) {}
    final remain = List<String>.from(widget.realtimeBloc.state.orderIds)
      ..removeWhere((id) => id == ackId);
    widget.realtimeBloc.add(RealtimeAcknowledgeEvent(acknowledgedIds: [ackId]));
    await _cubit.load(remain);
    if (remain.isEmpty && context.mounted) {
      Navigator.of(context).pop();
    }
  }
}
