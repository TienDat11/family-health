import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/orders/widgets/order_search_widget.dart';
import 'package:glasses/features/pages/orders/widgets/order_tabbar_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/order_list_filter_dialog.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/orders/order_item.dart';

@RoutePage()
class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen>
    with OrderListFilterDelegate {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: TitleHeader(title: context.orderManagement),
      body: Column(
        children: [
          SizedBox(height: UISizes.height.h8),
          OrderSearchWidget(
            onFilterPressed: onOrderFilterPressed,
          ),
          const OrderTabbarWidget(
            statuses: OrderStatus.values,
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(UISizes.square.r16),
              itemBuilder: (_, __) {
                return OrderItem(
                  onItemPressed: () {
                    context.router.push(const OrderDetailRoute());
                  },
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.height.h16);
              },
              itemCount: 10,
            ),
          ),
        ],
      ),
    );
  }

  void onOrderFilterPressed() {
    OrderListFilterDialog()
      ..initialize(context: context)
      ..delegate = this
      ..show();
  }
}
