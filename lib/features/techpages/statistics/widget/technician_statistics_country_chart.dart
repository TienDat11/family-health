import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class PieChartSection {
  final double value;
  final Color color;
  final String title;

  PieChartSection({
    required this.value,
    required this.color,
    required this.title,
  });
}

class TechnicianStatisticsCountryChart extends StatelessWidget {
  final List<PieChartSection> sections;

  const TechnicianStatisticsCountryChart({super.key, required this.sections});

  @override
  Widget build(BuildContext context) {
    return Container(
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
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            title: 'Khách hàng theo quốc gia',
            titleSize: UISizes.font.sp14,
            fontWeight: FontWeight.w600,
            titleColor: UIColors.text,
          ),
          SizedBox(height: UISizes.height.h16),
          Row(
            children: [
              SizedBox(
                height: 120,
                width: 120,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 40,
                    sections: sections
                        .map((section) => PieChartSectionData(
                              color: section.color,
                              value: section.value,
                              title: '',
                              radius: 20,
                            ))
                        .toList(),
                  ),
                ),
              ),
              SizedBox(width: UISizes.width.w32),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: sections.map(
                  (section) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        vertical: UISizes.height.h4,
                      ),
                      width: UISizes.width.w158,
                      child: Row(
                        children: [
                          Container(
                            width: UISizes.square.r12,
                            height: UISizes.square.r12,
                            color: section.color,
                          ),
                          SizedBox(width: UISizes.width.w4),
                          Expanded(
                            child: UIText(
                              title: section.title,
                              titleSize: UISizes.font.sp14,
                              titleColor: UIColors.text,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: UISizes.width.w8),
                          UIText(
                            title: '${section.value.toStringAsFixed(1)}%',
                            titleSize: UISizes.font.sp14,
                            titleColor: UIColors.text,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    );
                  },
                ).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
