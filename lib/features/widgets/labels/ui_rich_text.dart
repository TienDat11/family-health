import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';

class UIRichText extends StatelessWidget {
  final String title;

  /// label color appearance
  final Color? titleColor;

  final double? titleSize;

  final FontWeight? fontWeight;

  final FontStyle? fontStyle;

  final TextAlign? textAlign;

  /// The decorations to paint near the text (e.g., an underline).
  ///
  /// Multiple decorations can be applied using [TextDecoration.combine].
  final TextDecoration? decoration;

  final StrutStyle? strutStyle;

  final String? fontFamily;

  const UIRichText({
    super.key,
    required this.title,
    this.titleColor,
    this.titleSize,
    this.fontWeight,
    this.fontStyle,
    this.textAlign,
    this.decoration,
    this.strutStyle,
    this.fontFamily,
  });

  @override
  Widget build(BuildContext context) {
    return EasyRichText(
      title,
      textAlign: textAlign ?? TextAlign.start,
      patternList: [
        ///bold font
        EasyRichTextPattern(
          targetString: '(\\*)(.*?)(\\*)',
          matchBuilder: (BuildContext context, RegExpMatch? match) {
            return TextSpan(
              text: match?[0]?.replaceAll('*', ''),
              style: const TextStyle(fontWeight: FontWeight.bold),
            );
          },
        ),
      ],
      defaultStyle: TextStyle(
        decorationColor: titleColor ?? UIColors.black,
        fontFamily: fontFamily ?? UIFonts.gilroy,
        fontSize: titleSize ?? UISizes.font.sp14,
        color: titleColor ?? UIColors.black,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontStyle: fontStyle ?? FontStyle.normal,
        height: 4 / 3,
      ),
    );
  }
}
