import 'dart:math' as math;
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class TechnicianStatisticsOrderChart extends StatelessWidget {
  final List<double> dataPoints;

  const TechnicianStatisticsOrderChart({super.key, required this.dataPoints});

  @override
  Widget build(BuildContext context) {
    if (dataPoints.isEmpty) {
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
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: UIText(
                title: 'Thống kê đơn hàng',
              ),
            ),
            SizedBox(
              height: 358,
              child: Center(
                child: UIText(
                  title: 'Chưa có dữ liệu',
                ),
              ),
            ),
          ],
        ),
      );
    }

    final double maxVal = dataPoints.fold<double>(
      0,
      (m, e) => math.max(m, e),
    );

    const double horizontalInterval = 20.0;
    final double numberOfIntervalsNeeded =
        (maxVal / horizontalInterval).ceil().toDouble();
    final double maxY = numberOfIntervalsNeeded * horizontalInterval;
    final double maxX = math.max(6, dataPoints.length - 1).toDouble();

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: UIText(
              title: 'Thống kê đơn hàng',
            ),
          ),
          SizedBox(
            height: 358,
            child: LineChart(
              LineChartData(
                lineBarsData: [
                  LineChartBarData(
                    spots: List.generate(
                      dataPoints.length,
                      (index) => FlSpot(index.toDouble(), dataPoints[index]),
                    ),
                    isCurved: true,
                    gradient: LinearGradient(
                      colors: [
                        UIColors.primary,
                        UIColors.primary.withOpacity(0.5),
                      ],
                    ),
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          UIColors.primary.withOpacity(0.2),
                          UIColors.primary.withOpacity(0.0),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        switch (value.toInt()) {
                          case 0:
                            return UIText(
                              title: 'T2',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          case 1:
                            return UIText(
                              title: 'T3',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          case 2:
                            return UIText(
                              title: 'T4',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          case 3:
                            return UIText(
                              title: 'T5',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          case 4:
                            return UIText(
                              title: 'T6',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          case 5:
                            return UIText(
                              title: 'T7',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          case 6:
                            return UIText(
                              title: 'CN',
                              titleSize: UISizes.font.sp12,
                              titleColor: UIColors.title,
                              fontWeight: FontWeight.w400,
                            );
                          default:
                            return const UIText(title: '');
                        }
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return UIText(
                          title: '${value.toInt()}h',
                          titleSize: UISizes.font.sp12,
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                        );
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 10,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: UIColors.text.withOpacity(0.1),
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: UIColors.text.withOpacity(0.2),
                  ),
                ),
                minX: 0,
                maxX: maxX,
                minY: 0,
                maxY: maxY == 0 ? 140 : maxY,
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (touchedSpots) => touchedSpots.map((spot) {
                      return LineTooltipItem(
                        '${spot.y.toInt()}h\nT${(spot.x + 2).toInt()}',
                        TextStyle(
                          color: UIColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
