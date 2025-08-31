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

  bool get _isGreen =>
      (colorGrowth ?? '').toUpperCase().replaceAll('0X', '#') == '#22C55E';

  double _valueFontSize(BuildContext context) {
    final len = value.toString().length;
    final base = UISizes.font.sp32;
    if (len <= 5) return base;
    if (len <= 7) return UISizes.font.sp28;
    if (len <= 9) return UISizes.font.sp24;
    return UISizes.font.sp20;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: UISizes.width.w173,
      height: UISizes.height.h140,
      padding: EdgeInsets.symmetric(
        vertical: UISizes.width.w16,
        horizontal: UISizes.height.h13,
      ),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: UIText(
                  title: title,
                  titleSize: UISizes.font.sp14,
                  titleColor: UIColors.text,
                  fontWeight: FontWeight.w600,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              SizedBox(width: UISizes.width.w4),
              Flexible(
                flex: 2,
                child: Align(
                  alignment: Alignment.topRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if ((growth ?? '').isNotEmpty)
                        Flexible(
                          child: UIText(
                            title: growth!,
                            titleSize: UISizes.font.sp13,
                            fontWeight: FontWeight.w600,
                            titleColor:
                                _isGreen ? UIColors.green500 : UIColors.red500,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            textAlign: TextAlign.right,
                          ),
                        ),
                      if ((growth ?? '').isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(left: UISizes.width.w4),
                          child: SvgPicture.asset(
                            _isGreen ? UISvgs.wrongSvg : UISvgs.warningSvg,
                            width: UISizes.width.w16,
                            height: UISizes.height.h16,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: UISizes.height.h12),
          Expanded(
            child: Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.end,
                spacing: UISizes.width.w8,
                runSpacing: UISizes.height.h4,
                children: [
                  UIText(
                    title: value.toString(),
                    titleSize: _valueFontSize(context),
                    titleColor: UIColors.primary,
                    fontWeight: FontWeight.w700,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: UISizes.height.h4),
                    child: UIText(
                      title: unit,
                      titleSize: UISizes.font.sp18,
                      titleColor: UIColors.primary,
                      fontWeight: FontWeight.w500,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.only(top: UISizes.height.h4),
              child: UIText(
                title: comparison,
                titleSize: UISizes.font.sp10,
                titleColor: UIColors.title,
                fontWeight: FontWeight.w400,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
