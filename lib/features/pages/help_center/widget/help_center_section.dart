import 'package:flutter/cupertino.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_rich_text.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ComplaintSection extends StatelessWidget {
  final String title;
  final List<ComplaintStep> steps;

  const ComplaintSection({
    super.key,
    required this.title,
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: title,
          titleColor: UIColors.primaryColor,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp14,
        ),
        const SizedBox(height: 12),
        ...steps.expand((step) => [
              step,
              const SizedBox(height: 6),
            ]),
      ],
    );
  }
}

class ComplaintStep extends StatelessWidget {
  final String content;
  final bool isRichText;

  const ComplaintStep({
    super.key,
    required this.content,
    this.isRichText = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isRichText) {
      return UIRichText(
        title: content,
        titleColor: UIColors.text,
        titleSize: UISizes.font.sp14,
        fontWeight: FontWeight.w400,
      );
    } else {
      return UIText(
        title: content,
        titleColor: UIColors.text,
        titleSize: UISizes.font.sp14,
        fontWeight: FontWeight.w400,
      );
    }
  }
}
