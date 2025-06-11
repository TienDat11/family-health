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
class HelpCenterWalletScreen extends StatelessWidget {
  const HelpCenterWalletScreen({super.key});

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
              title: context.invoiceManagementTitle,
              titleColor: UIColors.primaryColor,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp18,
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: ComplaintSection(title: context.orderComplaintTitle, steps: [
              ComplaintStep(
                content: context.invoiceManagementStep1,
                isRichText: true,
              ),
              ComplaintStep(
                content: context.invoiceManagementStep2,
              ),
              ComplaintStep(
                content: context.invoiceManagementStep3,
              ),
              ComplaintStep(
                content: context.invoiceManagementStep4,
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
