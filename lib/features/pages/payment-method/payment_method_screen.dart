import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/pages/payment-method/widgets/add_new_payment_method_button.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';

@RoutePage()
class PaymentMethodScreen extends StatefulWidget {
  final PaymentMethod type;

  const PaymentMethodScreen({
    super.key,
    required this.type,
  });

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(
        title: context.paymentMethod,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
        children: [
          // const PaymentMethodItemWidget(method: PaymentMethod.techcombank),
          const PaymentMethodItemWidget.cash(),
          // const PaymentMethodItemWidget.wallet(),
          // const PaymentMethodItemWidget.momo(),
          const PaymentMethodItemWidget.credit(),
          // AddNewPaymentMethodButton(onAddMethodPressed: onAddMethodPressed),
        ],
      ),
    );
  }

  void onAddMethodPressed() {
    PaymentMethodAddDialog()
      ..initialize(context: context)
      ..show();
  }
}
