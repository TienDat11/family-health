import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/cart/widgets/cart_bottom_bar.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/carts/carts.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen>
    with CartBottomBarInterface, UICartPackageItemInterface {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.cart),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(UISizes.square.r16),
              itemBuilder: (_, __) {
                return UICartPackageItem(
                  onEditPressed: onEditPressed,
                );
              },
              separatorBuilder: (_, __) {
                return SizedBox(height: UISizes.square.r16);
              },
              itemCount: 10,
            ),
          ),
          CartBottomBar(pay: pay),
        ],
      ),
    );
  }

  @override
  void pay() {
    context.router.push(const PaymentRoute());
  }

  @override
  void onEditPressed() {
    CartServiceItemEditDialog()
      ..initialize(context: context)
      ..show();
  }
}
