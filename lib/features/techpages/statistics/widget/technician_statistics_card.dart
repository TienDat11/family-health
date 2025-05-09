import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class TechnicianStatisticsCard extends StatelessWidget {
  final String title;
  final int value;
  final String unit;
  final String comparison;
  final String? growth;
  final String? colorGrowth;

  const TechnicianStatisticsCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.comparison,
    this.growth,
    this.colorGrowth,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: 171,
        height: 141,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 13),
        decoration: BoxDecoration(
          color: UIColors.white,
          boxShadow: [
            BoxShadow(
              color: UIColors.black.withOpacity(0.04),
              blurRadius: UISizes.square.r12,
            ),
          ],
          borderRadius: BorderRadius.circular(UISizes.square.r12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                UIText(
                  title: title,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                ),
                const Spacer(),
                Column(
                    children: [
                      UIText(
                        title: growth ?? '',
                        fontWeight: FontWeight.w500,
                        titleColor: colorGrowth != '#22C55E'
                            ? UIColors.red500
                            : UIColors.green500,
                      ),
                      // if ((growth ?? '').isNotEmpty)
                      //   SvgPicture.asset(
                      //     colorGrowth == '#22C55E'
                      //         ? UISvgs.wrongSvg
                      //         : UISvgs.warningSvg,
                      //     width: MediaQuery.of(context).size.width,
                      //   ),
                    ]),
              ],
            ),
            SizedBox(height: UISizes.height.h12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                UIText(
                  title: value.toString(),
                  titleSize: UISizes.font.sp32,
                  titleColor: UIColors.primary,
                  fontWeight: FontWeight.w700,
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: UIText(
                    title: unit,
                    titleSize: UISizes.font.sp18,
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Align(
              alignment: Alignment.center,
              child: UIText(
                title: comparison,
                titleSize: UISizes.font.sp10,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
