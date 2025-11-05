import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/orders/bloc/order_bloc.dart';
import 'package:glasses/features/pages/orders/widgets/order_list_content_widget.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/pages/orders/widgets/order_tabbar_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/order_list_filter_dialog.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

@RoutePage()
class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen>
    with
        OrderListFilterDelegate,
        OrderCancelFormDialogDelegate,
        OrderCancelCompletedDialogDelegate {
  late OrderBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<OrderBloc>();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(InitializeOrderEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.orderManagement),
      body: BlocListener<OrderBloc, OrderState>(
        listenWhen: (prev, next) =>
            prev.errorMessage != next.errorMessage && prev.navTick == next.navTick,
        listener: (context, state) {
          final msg = state.errorMessage;
          if (msg != null && msg.trim().isNotEmpty) {
            ToastUtils.show(context, message: msg);
          }
        },
        child: Column(
          children: [
            SizedBox(height: UISizes.height.h8),
            FilterSearchWidget(
              onFilterPressed: onOrderFilterPressed,
              onSearchPressed: (value) {
                _bloc.add(SearchOrderEvent(search: value));
              },
              onReset: () {
                _bloc.add(SearchOrderEvent(search: ""));
              },
            ),
            BlocSelector<OrderBloc, OrderState, OrderStatus>(
              selector: (state) => state.tabSelected,
              builder: (_, tabSelected) {
                return OrderTabbarWidget(
                  selected: tabSelected,
                  statuses: OrderStatus.values,
                  onChanged: (OrderStatus newValue) {
                    _bloc.add(ChangedOrderStatusEvent(status: newValue));
                  },
                );
              },
            ),
            Expanded(
              child: OrderListContentWidget(
                onRefresh: () async {
                  _bloc.add(RefreshOrderListEvent());
                },
                onCancelRequest: onCancelPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onCancelPressed(OrderEntity entity) {
    OrderCancelFormDialog(entity: entity)
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  void onOrderFilterPressed() {
    OrderListFilterDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }

  @override
  void onCancelOrderRequest(
    OrderEntity entity,
    String reason,
    String description,
  ) {
    _bloc.add(CancelOrderStatusEvent(
      order: entity,
      reason: reason,
      description: description,
      onFailure: () {
        ToastUtils.show(
          context,
          message: "Huỷ đơn hàng thất bại. Vui lòng thử lại!",
        );
      },
      onSuccess: () {
        OrderCancelCompletedDialog(type: OrderCancelCompletedDialogType.list, orderId: entity.id)
          ..initialize(context: context)
          ..show();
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
