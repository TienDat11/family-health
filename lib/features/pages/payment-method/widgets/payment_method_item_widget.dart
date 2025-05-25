import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/features/common/fh_wallet_bloc/fh_wallet_bloc.dart';
import 'package:glasses/features/shared/money_utils.dart';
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
  final bool isSelected;
  final Function(PaymentMethod)? onSelected;

  const PaymentMethodItemWidget({
    super.key,
    this.method = PaymentMethod.credit,
    this.isSelected = false,
    this.onSelected,
  });

  const PaymentMethodItemWidget.wallet({
    super.key,
    this.method = PaymentMethod.familyHealthWallet,
    this.isSelected = false,
    this.onSelected,
  });

  const PaymentMethodItemWidget.cash({
    super.key,
    this.method = PaymentMethod.cash,
    this.isSelected = false,
    this.onSelected,
  });

  const PaymentMethodItemWidget.momo({
    super.key,
    this.method = PaymentMethod.momo,
    this.isSelected = false,
    this.onSelected,
  });

  const PaymentMethodItemWidget.credit({
    super.key,
    this.method = PaymentMethod.credit,
    this.isSelected = false,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (method == PaymentMethod.cash) {
      return PaymentMethodCash(
        isSelected: isSelected,
        onChanged: (newValue) {
          if (newValue) {
            onSelected?.call(PaymentMethod.cash);
          }
        },
      );
    }

    if (method == PaymentMethod.familyHealthWallet) {
      return PaymentMethodWallet(
        isSelected: isSelected,
        onChanged: (newValue) {
          if (newValue) {
            onSelected?.call(PaymentMethod.familyHealthWallet);
          }
        },
      );
    }

    if (method == PaymentMethod.momo) {
      return PaymentMethodMomo(
        isSelected: isSelected,
        onChanged: (newValue) {
          if (newValue) {
            onSelected?.call(PaymentMethod.momo);
          }
        },
      );
    }

    if (method == PaymentMethod.credit) {
      return PaymentMethodCreditCard(
        isSelected: isSelected,
        onChanged: (newValue) {
          if (newValue) {
            onSelected?.call(PaymentMethod.credit);
          }
        },
      );
    }

    return PaymentMethodBank(
      isSelected: isSelected,
      onChanged: (newValue) {
        if (newValue) {
          onSelected?.call(PaymentMethod.techcombank);
        }
      },
    );
  }
}
