import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/pages/help_center/widget/help_center_section.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class HelpCenterComplainScreen extends StatelessWidget {
  const HelpCenterComplainScreen({super.key});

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
              title: context.complaintTitle,
              titleColor: UIColors.primaryColor,
              fontWeight: FontWeight.w700,
              titleSize: UISizes.font.sp18,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: ComplaintSection(
              title: context.orderComplaintTitle,
              steps: [
                ComplaintStep(
                  content: context.orderComplaintStep1,
                  isRichText: true,
                ),
                ComplaintStep(
                  content: context.orderComplaintStep2,
                ),
                ComplaintStep(
                  content: context.orderComplaintStep3,
                  isRichText: true,
                ),
                ComplaintStep(
                  content: context.orderComplaintStep4,
                ),
                ComplaintStep(
                  content: context.orderComplaintStep5,
                ),
                ComplaintStep(
                  content: context.orderComplaintStep6,
                  isRichText: true,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: ComplaintSection(
              title: context.transactionComplaintTitle,
              steps: [
                ComplaintStep(
                  content: context.transactionComplaintStep1,
                  isRichText: true,
                ),
                ComplaintStep(
                  content: context.transactionComplaintStep2,
                ),
                ComplaintStep(
                  content: context.transactionComplaintStep3,
                  isRichText: true,
                ),
                ComplaintStep(
                  content: context.transactionComplaintStep4,
                ),
                ComplaintStep(
                  content: context.transactionComplaintStep5,
                ),
                ComplaintStep(
                  content: context.transactionComplaintStep6,
                  isRichText: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
