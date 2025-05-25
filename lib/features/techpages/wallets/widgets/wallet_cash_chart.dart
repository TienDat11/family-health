import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/statistic_transaction_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class WalletCashChart extends StatefulWidget {
  final double size;
  final StatisticTransactionEntity? entity;

  const WalletCashChart({
    super.key,
    required this.size,
    this.entity,
  });

  @override
  State<WalletCashChart> createState() => _WalletCashChartState();
}

class _WalletCashChartState extends State<WalletCashChart> {
  double radius = 0;
  @override
  void initState() {
    super.initState();
    radius = widget.size / 2;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: PieChart(
            PieChartData(
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {},
              ),
              borderData: FlBorderData(
                show: false,
              ),
              sectionsSpace: 0,
              centerSpaceRadius: 0,
              startDegreeOffset: -90,
              sections: showingSections(),
            ),
          ),
        ),
        Container(
          width: UISizes.square.r80,
          height: UISizes.square.r80,
          decoration: BoxDecoration(
            color: UIColors.white,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  List<PieChartSectionData> showingSections() {
    final failedValue = widget.entity?.failed.percent.toInt() ?? 0;
    final processingValue = widget.entity?.process.percent.toInt() ?? 0;
    final successValue = widget.entity?.success.percent.toInt() ?? 0;
    if (failedValue == 0 && processingValue == 0 && successValue == 0) {
      return List.generate(1, (i) {
        switch (i) {
          case 0:
            return PieChartSectionData(
              color: UIColors.gray100,
              value: 100,
              radius: radius,
              showTitle: false,
              badgePositionPercentageOffset: 1.0,
            );
          default:
            throw Exception('Oh no');
        }
      });
    }
    return List.generate(3, (i) {
      switch (i) {
        case 0:
          return PieChartSectionData(
            color: UIColors.red500,
            value: widget.entity?.failed.percent.toDouble() ?? 0.0,
            radius: radius,
            showTitle: false,
            badgeWidget: _Badge(
              "${widget.entity?.failed.percent.toInt() ?? 0}",
              size: UISizes.square.r55,
              borderColor: UIColors.cyan50,
            ),
            badgePositionPercentageOffset: 1.0,
          );
        case 1:
          return PieChartSectionData(
            color: UIColors.cyan500,
            value: widget.entity?.process.percent.toDouble() ?? 0.0,
            radius: radius,
            showTitle: false,
            badgeWidget: _Badge(
              "${widget.entity?.process.percent.toInt() ?? 0}",
              size: UISizes.square.r55,
              borderColor: UIColors.cyan50,
            ),
            badgePositionPercentageOffset: 1.0,
          );
        case 2:
          return PieChartSectionData(
            color: UIColors.primary,
            value: widget.entity?.success.percent.toDouble() ?? 0.0,
            radius: radius,
            showTitle: false,
            badgeWidget: _Badge(
              "${widget.entity?.success.percent.toInt() ?? 0}",
              size: UISizes.square.r55,
              borderColor: UIColors.cyan50,
            ),
            badgePositionPercentageOffset: 1.0,
          );
        default:
          throw Exception('Oh no');
      }
    });
  }
}

class _Badge extends StatelessWidget {
  const _Badge(
    this.value, {
    required this.size,
    required this.borderColor,
  });
  final String value;
  final double size;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: PieChart.defaultDuration,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: UIColors.enableBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            blurRadius: UISizes.square.r12,
            offset: const Offset(0, -4),
          )
        ],
      ),
      padding: EdgeInsets.all(size * .15),
      child: Center(
        child: UIText(
          title: context.percentage(value),
          titleSize: UISizes.font.sp14,
          titleColor: UIColors.text,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
