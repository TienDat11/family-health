import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_fonts.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';

class UISearchTextField extends StatelessWidget {
  final void Function(String)? onChanged;
  const UISearchTextField({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(UISizes.square.r40),
        border: Border.all(color: UIColors.enableBorder, width: 1),
        color: UIColors.white,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: UISizes.width.w16,
        vertical: UISizes.width.w12,
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            UISvgs.searchSvg,
            width: UISizes.width.w24,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              cursorColor: UIColors.focusBorder,
              style: TextStyle(
                fontSize: UISizes.font.sp14,
                color: UIColors.text,
                fontWeight: FontWeight.w500,
                fontFamily: UIFonts.gilroy,
              ),
              decoration: InputDecoration.collapsed(
                hintText: context.search,
                hintStyle: TextStyle(
                  fontSize: UISizes.font.sp14,
                  color: UIColors.hint,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  fontFamily: UIFonts.gilroy,
                ),
              ),
              onChanged: onChanged,
            ),
          )
        ],
      ),
    );
  }
}
