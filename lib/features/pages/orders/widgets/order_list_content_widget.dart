import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/orders/bloc/order_bloc.dart';
import 'package:glasses/features/pages/orders/use_combo_mapper.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/pages/orders/widgets/order_complains_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/orders/order_item.dart';
import 'package:glasses/features/widgets/skeletons/loading_skeleton.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

class OrderListContentWidget extends StatelessWidget
    implements
        CartServiceItemSelectPackageDialogDelegate,
        CartServiceItemTimeDialogV2Delegate {
  final RefreshCallback? onRefresh;
  final Function(OrderEntity)? onCancelRequest;

  const OrderListContentWidget({
    super.key,
    this.onRefresh,
    this.onCancelRequest,
  });

  Future<void> _onRefresh() async {
    await onRefresh?.call();
  }

  @override
  Widget build(BuildContext context) {
    final isInitialLoading = context.select<OrderBloc, bool>(
          (b) => b.state.isInitialLoading,
    );

    final child = isInitialLoading
        ? ListView.separated(
      padding: EdgeInsets.all(UISizes.square.r16),
      itemBuilder: (_, idx) {
        return LoadingSkeleton(
          height: UISizes.height.h214,
          width: double.maxFinite,
          borderRadius: UISizes.square.r12,
        );
      },
      separatorBuilder: (_, __) {
        return SizedBox(height: UISizes.height.h16);
      },
      itemCount: 4,
    )
        : _buildOrderList(context);

    return BlocListener<OrderBloc, OrderState>(
      listenWhen: (p, n) => p.navTick != n.navTick,
      listener: (ctx, s) {
        print('[OrderListContentWidget] listener fired: navTick=${s.navTick}'
            ' useComboOrderId=${s.useComboOrderId} error=${s.errorMessage}');
        print('[OrderListContentWidget] current tab orders len=${s.entities.length}');

        if (s.errorMessage != null) {
          print('[OrderListContentWidget] showing error toast: ${s.errorMessage}');
          ToastUtils.show(
            ctx,
            title: context.failed,
            message: s.errorMessage!,
            bgColor: UIColors.red300,
            prColor: UIColors.red500,
          );
          ctx.read<OrderBloc>().add(ClearOrderMessage());
          return;
        }
        if (s.useComboOrderId != null) {
          print('[OrderListContentWidget] has useComboOrderId=${s.useComboOrderId}, try find order in list');
          final orders = s.entities;
          OrderEntity? order;
          try {
            order = orders.firstWhere((e) => e.id == s.useComboOrderId);
          } catch (_) {
            order = null;
          }
          if (order != null) {
            print('[OrderListContentWidget] found order, start combo flow...');
            _startUseComboFlow(ctx, order);
          } else {
            print('[OrderListContentWidget] order NOT found in current tab -> maybe different tab data');
          }
          ctx.read<OrderBloc>().add(ConsumeUseComboNav());
        }
      },
      child: child,
    );
  }

  Widget _buildOrderList(BuildContext context) {
    final isComplainTab = context.select<OrderBloc, bool>(
          (b) => b.state.isComplainTab,
    );

    if (isComplainTab) {
      final complainEntities =
      context.select<OrderBloc, List<TechnicianComplainEntity>>(
            (b) => b.state.complainEntities,
      );

      if (complainEntities.isNotEmpty) {
        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: ListView.separated(
            padding: EdgeInsets.all(UISizes.square.r16),
            itemBuilder: (ctx, idx) {
              final entity = complainEntities.elementAt(idx);
              return OrderComplainsItem(
                complain: entity,
                onReOrder: () {
                  _onRefresh();
                },
                onDetail: () {
                  context.router.push(ComplainDetailRoute(id: entity.id));
                },
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemCount: complainEntities.length,
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: UISizes.height.h54),
          children: [
            UIText(
              title: context.sorryNoMatchingDataAvailable,
              titleColor: UIColors.text,
              titleSize: UISizes.font.sp14,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    } else {
      final entities = context.select<OrderBloc, List<OrderEntity>>(
            (b) => b.state.entities,
      );
      final cancellingIds = context
          .select<OrderBloc, Set<String>>((b) => b.state.cancellingOrderIds);
      final cancelledIds = context
          .select<OrderBloc, Set<String>>((b) => b.state.cancelledOrderIds);
      final usingIds =
      context.select<OrderBloc, Set<String>>((b) => b.state.usingComboIds);

      if (entities.isNotEmpty) {
        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: ListView.separated(
            padding: EdgeInsets.all(UISizes.square.r16),
            itemBuilder: (ctx, idx) {
              final entity = entities.elementAt(idx);
              final isCancelling = cancellingIds.contains(entity.id);
              final isCancelled = cancelledIds.contains(entity.id);
              return OrderItem(
                entity: entity,
                isCancelling: isCancelling,
                isCancelled: isCancelled,
                isUsingCombo: usingIds.contains(entity.id),
                onItemPressed: () {
                  context.router.push(OrderDetailRoute(id: entity.id));
                },
                onItemCanceled: () {
                  onCancelRequest?.call(entity);
                },
                onTakeReviewed: () {
                  context.router.push(ReviewRoute(orderId: entity.id));
                },
                onUseComboPressed: (e) {
                  print('[OrderListContentWidget] onUseComboPressed -> dispatch bloc event with orderId=${e.id}');
                  context.read<OrderBloc>().add(UseComboPressed(orderId: e.id));
                },
              );
            },
            separatorBuilder: (_, __) {
              return SizedBox(height: UISizes.height.h16);
            },
            itemCount: entities.length,
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: _onRefresh,
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: UISizes.height.h54),
          children: [
            UIText(
              title: context.sorryNoMatchingDataAvailable,
              titleColor: UIColors.text,
              titleSize: UISizes.font.sp14,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
  }

  Future<void> _startUseComboFlow(
      BuildContext context,
      OrderEntity order,
      ) async {
    print('[OrderListContentWidget] _startUseComboFlow begin for order=${order.id}');
    final mapped = UseComboMapper.fromOrder(order);
    final baseCart = mapped.cart;
    final items = mapped.items;
    print('[OrderListContentWidget] mapped items len=${items.length}');
    if (items.isEmpty) {
      print('[OrderListContentWidget] items empty -> stop flow');
      return;
    }

    final editBloc = featureLocator.get<CartServiceItemEditBloc>();
    editBloc.add(CartServiceItemClearEvent());

    for (int idx = 0; idx < items.length; idx++) {
      final item = items[idx];
      final isLast = idx == items.length - 1;
      print('[OrderListContentWidget] handling item $idx/${items.length - 1} id=${item.id}');

      final prebuilt = UseComboMapper.prebuiltForService(order, item.id);
      if (prebuilt == null) {
        print('[OrderListContentWidget] prebuilt is NULL for service=${item.id} -> stop flow');
        return;
      }

      final int remaining = order.numberUsageRemaining ?? 0;
      final Map<String, int> maxByOptionId = {
        for (final o in prebuilt.options) o.id: remaining
      };
      print('[OrderListContentWidget] remaining=$remaining maxByOptionId=${maxByOptionId.keys.length}');

      final pkgDlg = CartServiceItemSelectPackageDialog(
        entity: item,
        bloc: editBloc,
        limitToOne: true,
        allowQuantityAdjust: true,
        prebuiltPackageService: prebuilt,
        maxByOptionId: maxByOptionId,
      )
        ..initialize(context: context)
        ..delegate = this;

      print('[OrderListContentWidget] showing CartServiceItemSelectPackageDialog...');
      final ok = await pkgDlg.show();
      print('[OrderListContentWidget] CartServiceItemSelectPackageDialog result=$ok');
      if (ok != true) return;

      final selected = List<CartItemOptionEntity>.from(
        editBloc.state.selectedOptions ?? const [],
      );
      final counts = Map<String, int>.from(
        editBloc.state.numOfOptions ?? const {},
      );
      for (final o in selected) {
        o.numOfOption = counts[o.id] ?? 0;
        o.isSelected = true;
      }
      item.selectedOptions = selected;

      final tempCart = CartEntity(
        id: baseCart.id,
        serviceId: baseCart.serviceId,
        title: baseCart.title,
        thumbnail: baseCart.thumbnail,
        type: CartType.package,
        items: [item],
        surcharges: baseCart.surcharges,
        usageTime: baseCart.usageTime,
        orderMonthComboId: baseCart.orderMonthComboId,
        comboOptionMaxById: maxByOptionId,
      );

      final timeDlg = CartServiceItemSelectTimeDialogV2(
        cartEntity: tempCart,
        entity: item,
        flowMode: BookingFlowMode.purchase,
        bloc: editBloc,
        onPurchaseNavigate: isLast
            ? () {
          print('[OrderListContentWidget] navigate to PaymentRoute with final cart');
          if (!context.mounted) return;
          final finalCart = CartEntity(
            id: baseCart.id,
            serviceId: baseCart.serviceId,
            title: baseCart.title,
            thumbnail: baseCart.thumbnail,
            type: CartType.package,
            items: [item],
            surcharges: baseCart.surcharges,
            usageTime: baseCart.usageTime,
            orderMonthComboId: baseCart.orderMonthComboId,
            comboOptionMaxById: maxByOptionId,
          );
          context.router.push(PaymentRoute(entities: [finalCart]));
        }
            : null,
      )
        ..initialize(context: context)
        ..delegate = this;

      print('[OrderListContentWidget] showing CartServiceItemSelectTimeDialogV2...');
      final okTime = await timeDlg.show();
      print('[OrderListContentWidget] CartServiceItemSelectTimeDialogV2 result=$okTime');
      if (okTime != true) return;
    }
  }

  @override
  void onConfirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> selectedOptions,
    required Map<String, int> numOfOptions,
  }) {
    for (final o in selectedOptions) {
      o.numOfOption = numOfOptions[o.id] ?? o.numOfOption;
      o.isSelected = true;
    }
    entity.selectedOptions = selectedOptions;
  }

  @override
  void onTimeDialogV2Confirm({
    required CartItemEntity entity,
    required List<CartItemOptionEntity> options,
  }) {
    for (final o in options) {
      o.isSelected = true;
    }
    entity.selectedOptions = options;
  }
}
