import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/ui_radio_button.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

part 'payment_method_cash.dart';
part 'payment_method_wallet.dart';
part 'payment_method_momo.dart';
part 'payment_method_bank.dart';
part 'payment_method_credit_card.dart';

class PaymentMethodItemWidget extends StatelessWidget {
  final PaymentMethod method;

  const PaymentMethodItemWidget({
    super.key,
    this.method = PaymentMethod.credit,
  });

  const PaymentMethodItemWidget.wallet({
    super.key,
    this.method = PaymentMethod.familyHealthWallet,
  });

  const PaymentMethodItemWidget.cash({
    super.key,
    this.method = PaymentMethod.cash,
  });

  const PaymentMethodItemWidget.momo({
    super.key,
    this.method = PaymentMethod.momo,
  });

  const PaymentMethodItemWidget.credit({
    super.key,
    this.method = PaymentMethod.credit,
  });

  @override
  Widget build(BuildContext context) {
    if (method == PaymentMethod.cash) {
      return const PaymentMethodCash(isSelected: false);
    }

    if (method == PaymentMethod.familyHealthWallet) {
      return const PaymentMethodWallet(isSelected: true);
    }

    if (method == PaymentMethod.momo) {
      return const PaymentMethodMomo();
    }

    if (method == PaymentMethod.credit) {
      return const PaymentMethodCreditCard();
    }

    return const PaymentMethodBank(isSelected: true);
  }
}
