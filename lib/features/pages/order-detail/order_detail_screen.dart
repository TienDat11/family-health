import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/order-detail/widgets/combo_detail_actions_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_actions_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_address_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_information_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_package_list.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_payment_detail.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_payment_widget.dart';
import 'package:glasses/features/pages/orders/bloc/order_bloc.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/order_journey_dialog.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

mixin OrderDetailScreenInterface {
  void onViewOrderJourney();
  void openCancelOrderDialog();
}

@RoutePage()
class OrderDetailScreen extends StatefulWidget {
  final String id;

  const OrderDetailScreen({
    super.key,
    required this.id,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen>
    with
        OrderDetailScreenInterface,
        OrderCancelRequestDialogDelegate,
        OrderCancelFormDialogDelegate,
        OrderCancelCompletedDialogDelegate {
  late OrderDetailBloc _bloc;
  late OrderBloc _orderBloc;
  @override
  void initState() {
    _bloc = featureLocator.get<OrderDetailBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitialOrderDetailEvent(id: widget.id));
    });
    _orderBloc = featureLocator.get<OrderBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: BackTitleHeader(title: context.orderDetail),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: UISizes.height.h16),
              OrderDetailInformationWidget(
                onViewOrderJourney: onViewOrderJourney,
              ),
              SizedBox(height: UISizes.height.h16),
              const OrderDetailAddressWidget(),
              SizedBox(height: UISizes.height.h16),
              const OrderDetailPackageList(),
              SizedBox(height: UISizes.height.h16),
              const OrderDetailPaymentWidget(),
              SizedBox(height: UISizes.height.h16),
              const OrderDetailPaymentDetail(),
              SizedBox(height: UISizes.height.h16),
              BlocBuilder<OrderDetailBloc, OrderDetailState>(
                builder: (_, state) {
                  if (state.entity?.type == CartType.combo) {
                    return const ComboDetailActionsWidget();
                  }
                  return OrderDetailActionsWidget(
                    onComplainPressed: onComplainPressed,
                    openCancelOrderDialog: openCancelOrderDialog,
                    onTakeReviewPressed: () {
                      context.router.push(ReviewRoute(orderId: widget.id));
                    },
                    onReOrderPressed: _onReorderPressed,
                  );
                },
              ),
              SizedBox(height: UISizes.height.h16),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onRefresh() async {
    _bloc.add(RefreshOrderDetailEvent(id: widget.id));
    await _bloc.stream.skip(1).firstWhere((state) => !state.isLoading);
  }

  void onComplainPressed() {
    context.router.push(ComplainRoute(orderId: widget.id));
  }

  void _onReorderPressed() {
    if (_bloc.state.isReorderLoading) return;
    _bloc.add(
      ReorderOrderDetailEvent(
        onSuccess: (carts) {
          if (!mounted) return;
          if (carts.isEmpty) {
            ToastUtils.show(context, message: context.newOrdersError);
            return;
          }
          final santized = _sanitizeCartsForReorder(carts);
          context.router.push(
              PaymentRoute(entities: santized, address: _bloc.state.address));
        },
        onFailure: (_) {
          if (!mounted) return;
          ToastUtils.show(context, message: context.newOrdersError);
        },
      ),
    );
  }

  List<CartEntity> _sanitizeCartsForReorder(List<CartEntity> carts) {
    return carts.map((cart) {
      final newItems = cart.items.map((item) {
        final newOptions = item.selectedOptions.map((opt) {
          final clone = opt.clone()
            ..date = null
            ..time = null
            ..timeSurcharge = 0;
          return clone;
        }).toList();
        return CartItemEntity(
          id: item.id,
          thumbnail: item.thumbnail,
          title: item.title,
          selectedOptions: newOptions,
          price: item.price,
          discount: item.discount,
          numberUse: item.numberUse,
          giveMore: item.giveMore,
          isSelected: item.isSelected,
        );
      }).toList();

      return CartEntity(
        id: cart.id,
        title: cart.title,
        thumbnail: cart.thumbnail,
        type: cart.type,
        items: newItems,
        surcharges: cart.surcharges,
        usageTime: cart.usageTime,
      );
    }).toList();
  }

  @override
  void onViewOrderJourney() {
    final entity = _bloc.state.entity;
    if (entity == null) return;
    OrderJourneyDialog()
      ..initialize(context: context)
      ..order = entity
      ..show();
  }

  @override
  void openCancelOrderDialog() {
    OrderCancelRequestDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelPressed() {
    if (_bloc.state.entity == null) return;
    OrderCancelFormDialog(entity: _bloc.state.entity!)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onClosePressed() {}

  @override
  void onCancelOrderRequest(
      OrderEntity entity, String reason, String description) {
    _orderBloc.add(CancelOrderStatusEvent(
      order: entity,
      reason: reason,
      description: description,
      onFailure: () {},
      onSuccess: () {
        OrderCancelCompletedDialog(orderId: widget.id)
          ..initialize(context: context)
          ..delegate = this
          ..show();
        _bloc.add(InitialOrderDetailEvent(id: widget.id));
      },
    ));
  }

  @override
  void backToHome(BuildContext context) {
    context.router.push(HomeRoute());
  }

  @override
  void openOrder(BuildContext context, String orderId) {
    context.router.push(OrderDetailRoute(id: orderId));
  }
}
