import 'package:auto_route/annotations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/pages/help_center/widget/help_center_section.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class HelpCenterTransactionScreen extends StatelessWidget {
  const HelpCenterTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: UIColors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          BackTitleHeader(title: context.helpCenterTitle),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: UIText(
              title: context.depositWithdrawTitle,
              titleColor: UIColors.primaryColor,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp18,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: ComplaintSection(
              title: context.depositTitle,
              steps: [
                ComplaintStep(
                  content: context.step1LoginToFamilyHealthApp,
                  isRichText: true,
                ),
                ComplaintStep(
                  content: context.step2AccessWalletInPersonalSection,
                ),
                ComplaintStep(
                  content: context.step3SelectDepositMoney,
                ),
                ComplaintStep(
                  content: context.step4ChooseDepositMethod,
                ),
                ComplaintStep(
                  content: context.step5EnterAmountAndConfirm,
                ),
                ComplaintStep(
                  content: context.step6CompleteDepositAndWaitForConfirmation,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: ComplaintSection(
              title: context.withdrawTitle,
              steps: [
                ComplaintStep(
                  content: context.withdrawStep1LoginToFamilyHealthApp,
                ),
                ComplaintStep(
                  content: context.withdrawStep2AccessWalletInPersonalSection,
                ),
                ComplaintStep(
                  content: context.withdrawStep3SelectWithdrawMoney,
                ),
                ComplaintStep(
                  content: context.withdrawStep4CheckBalanceAndEnterAmount,
                ),
                ComplaintStep(
                  content: context.withdrawStep5ChooseReceivingMethod,
                ),
                ComplaintStep(
                  content: context.withdrawStep6ConfirmInfoAndSendRequest,
                ),
                ComplaintStep(
                  content: context.withdrawStep7WaitForSystemToProcess,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
