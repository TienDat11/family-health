import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_images.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/buttons/app_button_style.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class FamilyWalletScreen extends StatefulWidget {
  const FamilyWalletScreen({super.key});

  @override
  State<FamilyWalletScreen> createState() => _FamilyWalletScreenState();
}

class _FamilyWalletScreenState extends State<FamilyWalletScreen>
    with FamilyWalletConfirmDialogDelegate {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header:  BackTitleHeader(
        title: context.familyHealthWallet,
      ),
      body: Container(
        margin: EdgeInsets.only(top: UISizes.height.h40),
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Column(
          children: [
            Image.asset(
              UIImages.walletIcon,
              width: UISizes.square.r48,
              height: UISizes.square.r48,
            ),
            SizedBox(height: UISizes.height.h16),
            UIText(
              title: context.yourWalletBalance,
              titleSize: UISizes.font.sp14,
              titleColor: UIColors.title,
              fontWeight: FontWeight.w400,
            ),
            SizedBox(height: UISizes.height.h8),
            UIText(
              title: "12.500.000 VND",
              titleSize: UISizes.font.sp32,
              titleColor: UIColors.primary,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: UISizes.height.h16),
            Image.asset(UIImages.walletBanner),
            SizedBox(height: UISizes.height.h28),
            Row(
              children: [
                Flexible(
                  child: UIOutlinedButton(
                    onPressed: () {
                      context.router.push(const FamilyWalletWithdrawRoute());
                    },
                    isFullWidth: true,
                    style: AppButtonStyle.primaryOutlineButtonStyle,
                    child: UIText(
                      title: context.withdrawMoney,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                SizedBox(width: UISizes.square.r16),
                Flexible(
                  child: UIFullFillButton(
                    onPressed: () {
                      FamilyWalletConfirmDialog()
                        ..initialize(context: context)
                        ..delegate = this
                        ..show();
                    },
                    isFullWidth: true,
                    backgroundColor: UIColors.primary,
                    child: UIText(
                      title: context.depositMoneyIntoWallet,
                      titleColor: UIColors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onClose() {}

  @override
  void onConfirm() {
    context.router.push(const FamilyWalletDepositSuccessRoute());
  }
}
