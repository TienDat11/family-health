import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/payment-method/widgets/add_new_payment_method_button.dart';
import 'package:glasses/features/pages/payment-method/widgets/payment_method_item_widget.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class FamilyWalletWithdrawScreen extends StatefulWidget {
  const FamilyWalletWithdrawScreen({super.key});

  @override
  State<FamilyWalletWithdrawScreen> createState() =>
      _FamilyWalletWithdrawScreenState();
}

class _FamilyWalletWithdrawScreenState
    extends State<FamilyWalletWithdrawScreen> {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: BackTitleHeader(
        title: context.withdrawMoney,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
        child: Wrap(
          runSpacing: UISizes.height.h16,
          children: [
            Container(
              color: UIColors.white,
              padding: EdgeInsets.symmetric(
                vertical: UISizes.height.h16,
                horizontal: UISizes.width.w16,
              ),
              child: Wrap(
                runSpacing: UISizes.height.h8,
                children: [
                  UIText(
                    title: context.withdrawalAmount,
                    titleColor: UIColors.title,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp14,
                  ),
                  UITextField(),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: UIColors.white,
                  padding: EdgeInsets.symmetric(
                    vertical: UISizes.height.h16,
                    horizontal: UISizes.width.w16,
                  ),
                  child: Row(
                    children: [
                      UIText(
                        title: context.withdrawToWallet,
                        titleColor: UIColors.primary,
                        titleSize: UISizes.font.sp14,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const PaymentMethodBank(isSelected: true),
                const PaymentMethodItemWidget.wallet(),
                const PaymentMethodItemWidget.momo(),
                const PaymentMethodItemWidget.credit(),
                AddNewPaymentMethodButton(onAddMethodPressed: () {}),
              ],
            ),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: UISizes.height.h16,
                horizontal: UISizes.width.w16,
              ),
              child: UIFullFillButton(
                onPressed: () {
                  context.router.push(const FamilyWalletWithdrawSuccessRoute());
                },
                isFullWidth: true,
                backgroundColor: UIColors.primary,
                child: UIText(
                  title: context.withdrawMoney,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
