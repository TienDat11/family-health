import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class UIBadge extends StatelessWidget {
  final int numOfItems;

  const UIBadge({
    super.key,
    required this.numOfItems,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 0,
      child: Container(
        height: UISizes.square.r16,
        constraints: BoxConstraints(
          minWidth: UISizes.square.r16,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: UIColors.red500,
          borderRadius: BorderRadius.circular(UISizes.square.r8),
        ),
        padding: EdgeInsets.symmetric(horizontal: UISizes.square.r4),
        child: UIText(
         title: context.numOfItems(numOfItems),

          titleSize: UISizes.font.sp10,
          fontWeight: FontWeight.w500,
          titleColor: UIColors.white,
          fontFamily: UIFonts.oswald,
        ),
      ),
    );
  }
}
