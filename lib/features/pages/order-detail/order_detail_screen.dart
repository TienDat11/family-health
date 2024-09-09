import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_actions_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_address_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_complain_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_information_widget.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_package_list.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_payment_detail.dart';
import 'package:glasses/features/pages/order-detail/widgets/order_detail_payment_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';

@RoutePage()
class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.orderDetail),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: UISizes.height.h16),
            const OrderDetailInformationWidget(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailAddressWidget(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailPackageList(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailPaymentWidget(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailPaymentDetail(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailComplainWidget(),
            SizedBox(height: UISizes.height.h16),
            const OrderDetailActionsWidget(),
            SizedBox(height: UISizes.height.h16),
          ],
        ),
      ),
    );
  }
}
