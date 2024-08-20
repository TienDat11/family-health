import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class UIRequiredText extends StatelessWidget {
  /// label title
  final String title;

  /// label color appearance
  final Color? titleColor;

  final double? titleSize;

  final FontWeight? fontWeight;

  final FontStyle? fontStyle;

  const UIRequiredText({
    super.key,
    required this.title,
    this.titleColor,
    this.titleSize,
    this.fontWeight,
    this.fontStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: UISizes.width.w2,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: UIFonts.gilroy,
            fontSize: titleSize ?? UISizes.font.sp14,
            color: titleColor ?? UIColors.black,
            fontWeight: fontWeight ?? FontWeight.normal,
            fontStyle: fontStyle ?? FontStyle.normal,
          ),
        ),
        Text(
          "*",
          style: TextStyle(
            fontFamily: UIFonts.gilroy,
            fontSize: titleSize ?? UISizes.font.sp14,
            color: UIColors.red500,
            fontWeight: fontWeight ?? FontWeight.normal,
            fontStyle: fontStyle ?? FontStyle.normal,
          ),
        ),
      ],
    );
  }
}
