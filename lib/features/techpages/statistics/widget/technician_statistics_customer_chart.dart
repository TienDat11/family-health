import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TechnicianStatisticsCustomerChart extends StatelessWidget {
  final List<List<double>> data;

  const TechnicianStatisticsCustomerChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    double maxY = calculateMaxY(data);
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
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                UIText(
                  title: 'Thống kê khách hàng',
                  titleSize: UISizes.font.sp14,
                  fontWeight: FontWeight.w600,
                  titleColor: UIColors.text,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: UIColors.primaryColor,
                          ),
                        ),
                        const SizedBox(width: 4),
                        UIText(
                          title: 'Nam',
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.text,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: UIColors.green500,
                          ),
                        ),
                        const SizedBox(width: 4),
                        UIText(
                          title: 'Nữ',
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.text,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            height: 358,
            padding: EdgeInsets.all(UISizes.square.r12),
            child: BarChart(
              BarChartData(
                barGroups: List.generate(data.length, (x) {
                  return BarChartGroupData(
                    x: x,
                    barRods: [
                      BarChartRodData(
                        toY: data[x][0],
                        color: UIColors.primaryColor,
                        width: 10,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      BarChartRodData(
                        toY: data[x][1],
                        color: UIColors.green500,
                        width: 10,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                    barsSpace: 4,
                  );
                }),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        List<String> daysOfWeek = [
                          'T2',
                          'T3',
                          'T4',
                          'T5',
                          'T6',
                          'T7',
                          'CN'
                        ];
                        int index = value.toInt();
                        return index < daysOfWeek.length
                            ? UIText(
                                title: daysOfWeek[index],
                                titleSize: UISizes.font.sp12,
                                titleColor: UIColors.title,
                                fontWeight: FontWeight.w400,
                              )
                            : UIText(title: '');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      interval: maxY / 5,
                      getTitlesWidget: (value, meta) {
                        return UIText(title: '${value.toInt()}');
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxY / 5,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: UIColors.text.withOpacity(0.1),
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: UIColors.text.withOpacity(0.2)),
                ),
                minY: 0,
                maxY: maxY,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (group) =>
                        UIColors.primary.withOpacity(0.8),
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      String category = rodIndex == 0 ? 'Nam' : 'Nữ';
                      return BarTooltipItem(
                        '$category: ${rod.toY.toInt()}',
                        TextStyle(
                            color: UIColors.white, fontWeight: FontWeight.w600),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  double calculateMaxY(List<List<double>> data) {
    if (data.isEmpty) return 5.0;
    double maxValue =
        data.expand((pair) => pair).reduce((a, b) => a > b ? a : b);
    int c = (maxValue / 10).ceil();
    if (c == 0) {
      return 5.0;
    }
    return c * 5.0;
  }
}
