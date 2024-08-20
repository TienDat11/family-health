import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class UIText extends StatelessWidget {
  /// label title
  final String title;

  /// label color appearance
  final Color? titleColor;

  final double? titleSize;

  final FontWeight? fontWeight;

  final FontStyle? fontStyle;

  final TextAlign? textAlign;

  const UIText({
    super.key,
    required this.title,
    this.titleColor,
    this.titleSize,
    this.fontWeight,
    this.fontStyle,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: UIFonts.gilroy,
        fontSize: titleSize ?? UISizes.font.sp14,
        color: titleColor ?? UIColors.black,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontStyle: fontStyle ?? FontStyle.normal,
      ),
    );
  }
}
