import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ServiceServeTime extends StatelessWidget {
  const ServiceServeTime({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          title: context.serveTimed(context.serveTime),
          titleColor: UIColors.text,
          fontWeight: FontWeight.w700,
          titleSize: UISizes.font.sp16,
        ),
        SizedBox(height: UISizes.height.h12),
        Row(
          children: [
            Row(
              children: [
                SvgPicture.asset(UISvgs.timerSvg),
                SizedBox(width: UISizes.width.w8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.mondayToFriday(
                          context.monday, context.friday),
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp12,
                    ),
                    UIText(
                      title: "09:00 - 19:00",
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                )
              ],
            ),
            SizedBox(width: UISizes.width.w40),
            Row(
              children: [
                SvgPicture.asset(UISvgs.timerSvg),
                SizedBox(width: UISizes.width.w8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UIText(
                      title: context.weekend(context.saturday, context.sunday),
                      titleColor: UIColors.title,
                      fontWeight: FontWeight.w400,
                      titleSize: UISizes.font.sp12,
                    ),
                    UIText(
                      title: "08:30 - 21:00",
                      titleColor: UIColors.text,
                      fontWeight: FontWeight.w600,
                      titleSize: UISizes.font.sp14,
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ],
    );
  }
}
