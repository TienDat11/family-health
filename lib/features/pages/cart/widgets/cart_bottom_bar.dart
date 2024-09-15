import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/buttons/buttons.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

mixin CartBottomBarInterface {
  void pay();
}

class CartBottomBar extends StatelessWidget {
  final VoidCallback? pay;

  const CartBottomBar({
    super.key,
    this.pay,
  });

  @override
  Widget build(BuildContext context) {
    final paddingBottom =
        max(MediaQuery.of(context).padding.bottom, UISizes.height.h16);

    return Container(
      height: UISizes.height.h62 + paddingBottom,
      padding: EdgeInsets.only(
        bottom: paddingBottom,
        top: UISizes.height.h16,
        left: UISizes.width.w16,
        right: UISizes.width.w16,
      ),
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.selected,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: context.numOfSelectedServices("02"),
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIText(
                  title: context.totalAmount,
                  titleColor: UIColors.title,
                  fontWeight: FontWeight.w400,
                  titleSize: UISizes.font.sp12,
                ),
                SizedBox(height: UISizes.height.h4),
                UIText(
                  title: context.vnd("600.000"),
                  titleColor: UIColors.primaryColor,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp14,
                ),
              ],
            ),
          ),
          UIFullFillButton(
            onPressed: pay,
            backgroundColor: UIColors.primary,
            child: Row(
              children: [
                UIText(
                  title: context.pay,
                  titleColor: UIColors.white,
                  fontWeight: FontWeight.w500,
                  titleSize: UISizes.font.sp13,
                ),
                SizedBox(width: UISizes.width.w4),
                SizedBox(
                  width: UISizes.square.r20,
                  height: UISizes.square.r20,
                  child: SvgPicture.asset(UISvgs.directionRightSvg),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
