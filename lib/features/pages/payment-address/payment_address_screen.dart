import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/address/add_new_payment_address_button.dart';
import 'package:glasses/features/widgets/address/payment_address_item.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/common/flexible_scroll_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class PaymentAddressScreen extends StatefulWidget {
  const PaymentAddressScreen({super.key});

  @override
  State<PaymentAddressScreen> createState() => _PaymentAddressScreenState();
}

class _PaymentAddressScreenState extends State<PaymentAddressScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(title: context.address),
      body: FlexibleScrollView(
        padding: EdgeInsets.symmetric(vertical: UISizes.square.r16),
        child: Column(
          children: [
            ListView.separated(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (_, idx) {
                return PaymentAddressItem(
                  isSelected: idx == 1,
                  isDefault: idx == 1,
                  editable: true,
                );
              },
              separatorBuilder: (_, __) {
                return Divider(
                  color: UIColors.enableBorder,
                  height: UISizes.height.h1,
                );
              },
              itemCount: 10,
            ),
            AddNewPaymentAddressButton(
              onAddAddressPressed: onAddNewAddress,
            ),
          ],
        ),
      ),
    );
  }

  void onAddNewAddress() {
    PaymentAddressAddDialog()
      ..initialize(context: context)
      ..show();
  }
}
