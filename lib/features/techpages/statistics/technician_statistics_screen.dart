import 'package:auto_route/annotations.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

@RoutePage()
class TechnicianStatisticScreen extends StatefulWidget {
  const TechnicianStatisticScreen({super.key});

  @override
  State createState() => _TechnicianStatisticScreenState();
}

class _TechnicianStatisticScreenState extends State {
  @override
  Widget build(BuildContext context) {
    return BaseView(
      header: const BackTitleHeader(
        title: "Thống kê ",
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            FilterSearchWidget(
              onFilterPressed: () {},
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: UISizes.height.h12,
                      horizontal: UISizes.width.w24,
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
                      children: [
                        UIText(
                          title: "Đơn đã đặt",
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.text,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: UISizes.height.h12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            UIText(
                              title: "81",
                              titleSize: UISizes.font.sp32,
                              titleColor: UIColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: UIText(
                                title: "đơn",
                                titleSize: UISizes.font.sp18,
                                titleColor: UIColors.primary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h12),
                        UIText(
                          title: "So với 39 đơn tháng trước",
                          titleSize: UISizes.font.sp10,
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w14),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: UISizes.height.h12,
                      horizontal: UISizes.width.w24,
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
                      children: [
                        UIText(
                          title: "Số khách hàng",
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.text,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: UISizes.height.h12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            UIText(
                              title: "81",
                              titleSize: UISizes.font.sp32,
                              titleColor: UIColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: UIText(
                                title: "Khách",
                                titleSize: UISizes.font.sp18,
                                titleColor: UIColors.primary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h12),
                        UIText(
                          title: "So với 79 khách hàng tháng trước đó",
                          titleSize: UISizes.font.sp10,
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: UISizes.height.h12,
                      horizontal: UISizes.width.w24,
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
                      children: [
                        UIText(
                          title: "Kỹ thuật viên",
                          titleSize: UISizes.font.sp14,
                          titleColor: UIColors.text,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: UISizes.height.h12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            UIText(
                              title: "42",
                              titleSize: UISizes.font.sp32,
                              titleColor: UIColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                            const SizedBox(width: 8),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: UIText(
                                title: "KTV",
                                titleSize: UISizes.font.sp16,
                                titleColor: UIColors.primary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: UISizes.height.h12),
                        UIText(
                          title: "Đã chọn làm dịch vụ",
                          titleSize: UISizes.font.sp10,
                          titleColor: UIColors.title,
                          fontWeight: FontWeight.w400,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: UISizes.width.w14),
                const Expanded(child: SizedBox()),
              ],
            ),
            const SizedBox(height: 16),
            Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: UIText(
                      title: 'Thống kê đơn hàng',
                      titleSize: UISizes.font.sp14,
                      fontWeight: FontWeight.w600,
                      titleColor: UIColors.text,
                    ),
                  ),
                  Container(
                    height: 358,
                    child: LineChart(
                      LineChartData(
                        lineBarsData: [
                          LineChartBarData(
                            spots: [
                              FlSpot(0, 60),
                              FlSpot(1, 70),
                              FlSpot(2, 65),
                              FlSpot(3, 80),
                              FlSpot(4, 81),
                              FlSpot(5, 75),
                              FlSpot(6, 70),
                            ],
                            isCurved: true,
                            gradient: LinearGradient(
                              colors: [
                                UIColors.primary,
                                UIColors.primary.withOpacity(0.5)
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
                                      title: 'T8',
                                      titleSize: UISizes.font.sp12,
                                      titleColor: UIColors.title,
                                      fontWeight: FontWeight.w400,
                                    );
                                  default:
                                    return const UIText(
                                      title: '',
                                    );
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
                                  title: '${value.toInt()}đ',
                                  titleSize: UISizes.font.sp12,
                                  titleColor: UIColors.title,
                                  fontWeight: FontWeight.w400,
                                );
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
                          horizontalInterval: 10,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                              color: UIColors.text.withOpacity(0.1),
                              strokeWidth: 1,
                            );
                          },
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border:
                              Border.all(color: UIColors.text.withOpacity(0.2)),
                        ),
                        minX: 0,
                        maxX: 7,
                        minY: 0,
                        maxY: 140,
                        lineTouchData: LineTouchData(
                          touchTooltipData: LineTouchTooltipData(
                            getTooltipItems: (touchedSpots) {
                              return touchedSpots.map((spot) {
                                return LineTooltipItem(
                                  '${spot.y.toInt()}h\nT${spot.x.toInt() + 2}',
                                  TextStyle(
                                      color: UIColors.white,
                                      fontWeight: FontWeight.w600),
                                );
                              }).toList();
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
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
                  Container(
                    child: Padding(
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
                  ),
                  Container(
                    height: 358,
                    padding: EdgeInsets.all(UISizes.square.r12),
                    child: Stack(
                      children: [
                        BarChart(
                          BarChartData(
                            barGroups: [
                              BarChartGroupData(
                                x: 0,
                                barRods: [
                                  BarChartRodData(
                                    toY: 60,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 40,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
                              ),
                              BarChartGroupData(
                                x: 1,
                                barRods: [
                                  BarChartRodData(
                                    toY: 80,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 60,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
                              ),
                              BarChartGroupData(
                                x: 2,
                                barRods: [
                                  BarChartRodData(
                                    toY: 65,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 50,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
                              ),
                              BarChartGroupData(
                                x: 3,
                                barRods: [
                                  BarChartRodData(
                                    toY: 90,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 70,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
                              ),
                              BarChartGroupData(
                                x: 4,
                                barRods: [
                                  BarChartRodData(
                                    toY: 85,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 75,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
                              ),
                              BarChartGroupData(
                                x: 5,
                                barRods: [
                                  BarChartRodData(
                                    toY: 70,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 60,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
                              ),
                              BarChartGroupData(
                                x: 6,
                                barRods: [
                                  BarChartRodData(
                                    toY: 75,
                                    color: UIColors.primaryColor,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  BarChartRodData(
                                    toY: 65,
                                    color: UIColors.green500,
                                    width: 10,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ],
                                barsSpace: 4,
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
                                          title: 'T8',
                                          titleSize: UISizes.font.sp12,
                                          titleColor: UIColors.title,
                                          fontWeight: FontWeight.w400,
                                        );
                                      default:
                                        return UIText(
                                          title: '',
                                          titleSize: UISizes.font.sp12,
                                          titleColor: UIColors.title,
                                          fontWeight: FontWeight.w400,
                                        );
                                    }
                                  },
                                ),
                              ),
                              leftTitles: AxisTitles(
                                sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 40,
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
                              horizontalInterval: 20,
                              getDrawingHorizontalLine: (value) {
                                return FlLine(
                                  color: UIColors.text.withOpacity(0.1),
                                  strokeWidth: 1,
                                );
                              },
                            ),
                            borderData: FlBorderData(
                              show: true,
                              border: Border.all(
                                  color: UIColors.text.withOpacity(0.2)),
                            ),
                            minY: 0,
                            maxY: 140,
                            barTouchData: BarTouchData(
                              touchTooltipData: BarTouchTooltipData(
                                getTooltipColor: (group) =>
                                    UIColors.primary.withOpacity(0.8),
                                getTooltipItem:
                                    (group, groupIndex, rod, rodIndex) {
                                  String category =
                                      rodIndex == 0 ? 'Nam' : 'Nữ';
                                  return BarTooltipItem(
                                    '$category: ${rod.toY.toInt()}',
                                    TextStyle(
                                        color: UIColors.white,
                                        fontWeight: FontWeight.w600),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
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
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      SizedBox(
                          height: 120,
                          width: 120,
                          child: PieChart(
                            PieChartData(
                              sectionsSpace: 0,
                              centerSpaceRadius: 40,
                              sections: [
                                PieChartSectionData(
                                  color: UIColors.orange500,
                                  value: 38.6,
                                  title: '',
                                  radius: 20,
                                ),
                                PieChartSectionData(
                                  color: UIColors.primaryColor,
                                  value: 22.5,
                                  title: '',
                                  radius: 20,
                                ),
                                PieChartSectionData(
                                  color: UIColors.green500,
                                  value: 30.8,
                                  title: '',
                                  radius: 20,
                                ),
                                PieChartSectionData(
                                  color: Color(0xFFB0BEC5),
                                  value: 8.1,
                                  title: '',
                                  radius: 20,
                                ),
                              ],
                            ),
                          )),
                      const SizedBox(width: 32),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      width: 10,
                                      height: 10,
                                      color: UIColors.orange500),
                                  const SizedBox(width: 5),
                                  UIText(
                                    title: 'Hàn Quốc',
                                    titleSize: UISizes.font.sp14,
                                    titleColor: UIColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              UIText(
                                title: '38.6%',
                                titleSize: UISizes.font.sp14,
                                titleColor: UIColors.text,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      width: 10,
                                      height: 10,
                                      color: UIColors.primaryColor),
                                  const SizedBox(width: 5),
                                  UIText(
                                    title: 'Việt Nam',
                                    titleSize: UISizes.font.sp14,
                                    titleColor: UIColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              UIText(
                                title: '22.5%',
                                titleSize: UISizes.font.sp14,
                                titleColor: UIColors.text,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      width: 10,
                                      height: 10,
                                      color: UIColors.green500),
                                  const SizedBox(width: 5),
                                  UIText(
                                    title: 'Hoa Kỳ',
                                    titleSize: UISizes.font.sp14,
                                    titleColor: UIColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              UIText(
                                title: '30.8%',
                                titleSize: UISizes.font.sp14,
                                titleColor: UIColors.text,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                      width: 10,
                                      height: 10,
                                      color: Color(0xFFB0BEC5)),
                                  const SizedBox(width: 5),
                                  UIText(
                                    title: 'Khác',
                                    titleSize: UISizes.font.sp14,
                                    titleColor: UIColors.text,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),

                              UIText(
                                title: '8.1%',
                                titleSize: UISizes.font.sp14,
                                titleColor: UIColors.text,
                                fontWeight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
