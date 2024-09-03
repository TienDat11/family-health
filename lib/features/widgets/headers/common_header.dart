import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class CommonHeader extends StatelessWidget {
  const CommonHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      color: UIColors.background,
      padding: EdgeInsets.only(top: statusBarHeight),
      height: UISizes.square.r56 + statusBarHeight,
      width: screenWidth,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: UISizes.width.w16),
        child: Row(
          children: [
            Container(
              height: UISizes.square.r44,
              width: UISizes.square.r44,
              decoration: BoxDecoration(
                color: UIColors.white,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(UISvgs.profileOffSvg),
            ),
            SizedBox(width: UISizes.width.w12),
            Expanded(
              child: Wrap(
                direction: Axis.vertical,
                runSpacing: UISizes.height.h4,
                children: [
                  UIText(
                    title: "Hi, Thu Duyên Nguyễn",
                    titleColor: UIColors.text,
                    titleSize: UISizes.font.sp16,
                    fontWeight: FontWeight.w800,
                  ),
                  Row(
                    children: [
                      UIText(
                        title: "Mã giới thiệu: ",
                        titleColor: UIColors.title,
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w400,
                      ),
                      UIText(
                        title: "FH123456",
                        titleColor: UIColors.primaryColor,
                        titleSize: UISizes.font.sp12,
                        fontWeight: FontWeight.w400,
                      ),
                      SizedBox(width: UISizes.width.w4),
                      SvgPicture.asset(UISvgs.clipboardsSvg)
                    ],
                  )
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            Container(
              height: UISizes.square.r44,
              width: UISizes.square.r44,
              decoration: BoxDecoration(
                color: UIColors.white,
                shape: BoxShape.circle,
              ),
              child: Stack(
                children: [
                  Align(child: SvgPicture.asset(UISvgs.cartSvg)),
                ],
              ),
            ),
            SizedBox(width: UISizes.width.w12),
            Container(
              height: UISizes.square.r44,
              width: UISizes.square.r44,
              decoration: BoxDecoration(
                color: UIColors.white,
                shape: BoxShape.circle,
              ),
              child: Stack(
                children: [
                  Align(child: SvgPicture.asset(UISvgs.notificationSvg)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
