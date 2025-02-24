import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/pages/profile-payment/widgets/profile_payment_bank_item.dart';
import 'package:glasses/features/pages/profile-payment/widgets/profile_payment_credit_item.dart';
import 'package:glasses/features/pages/profile-payment/widgets/profile_payment_wallet_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ProfilePaymentMethodList extends StatelessWidget {
  final VoidCallback? onAddCreditPayment;
  final VoidCallback? onAddBankPayment;
  final VoidCallback? onEditWalletPayment;

  const ProfilePaymentMethodList({
    super.key,
    this.onAddBankPayment,
    this.onAddCreditPayment,
    this.onEditWalletPayment,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: UISizes.height.h16),
      child: Wrap(
        runSpacing: UISizes.height.h16,
        children: [
          Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Wrap(
              runSpacing: UISizes.height.h12,
              children: [
                Row(
                  children: [
                    UIText(
                      title: context.creditDebitCard,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: onAddCreditPayment,
                      child: SvgPicture.asset(
                        UISvgs.plusSvg,
                        colorFilter: ColorFilter.mode(
                          UIColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                const ProfilePaymentCreditItem.visa(),
                const ProfilePaymentCreditItem.mastercard(),
                const ProfilePaymentCreditItem.jcb(),
              ],
            ),
          ),
          Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Wrap(
              runSpacing: UISizes.height.h12,
              children: [
                Row(
                  children: [
                    UIText(
                      title: context.bankAccount,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: onAddBankPayment,
                      child: SvgPicture.asset(
                        UISvgs.plusSvg,
                        colorFilter: ColorFilter.mode(
                          UIColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                const ProfilePaymentBankItem.techcombank(),
                const ProfilePaymentBankItem.viettinbank(),
              ],
            ),
          ),
          Container(
            color: UIColors.white,
            padding: EdgeInsets.all(UISizes.square.r16),
            child: Wrap(
              runSpacing: UISizes.height.h12,
              children: [
                Row(
                  children: [
                    UIText(
                      title: context.familyHealthWallet,
                      titleSize: UISizes.font.sp14,
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: onEditWalletPayment,
                      child: SvgPicture.asset(
                        UISvgs.editSvg,
                        colorFilter: ColorFilter.mode(
                          UIColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                const ProfilePaymentWalletItem(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
