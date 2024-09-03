import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class TitleHeader extends StatelessWidget {
  final String title;
  const TitleHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.only(top: statusBarHeight),
      height: UISizes.square.r56 + statusBarHeight,
      width: screenWidth,
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
          ),
        ],
      ),
      child: Center(
        child: UIText(
          title: title,
          fontWeight: FontWeight.w500,
          titleSize: UISizes.font.sp16,
          titleColor: UIColors.text,
        ),
      ),
    );
  }
}
