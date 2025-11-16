import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/techpages/statistics/bloc/technician_statistics_bloc.dart';
import 'package:glasses/features/techpages/statistics/widget/technician_statistics_card.dart';
import 'package:glasses/features/techpages/statistics/widget/technician_statistics_country_chart.dart';
import 'package:glasses/features/techpages/statistics/widget/technician_statistics_customer_chart.dart';
import 'package:glasses/features/techpages/statistics/widget/technician_statistics_order_chart.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/filter_search/filter_search_widget.dart';
import 'package:glasses/features/widgets/headers/back_title_header.dart';
import 'package:glasses/features/widgets/textfields/ui_dropdown_calendar_field.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/shared/utils/log_utils.dart';

@RoutePage()
class TechnicianStatisticScreen extends StatefulWidget {
  const TechnicianStatisticScreen({super.key});

  @override
  State<TechnicianStatisticScreen> createState() =>
      _TechnicianStatisticScreenState();
}

class _TechnicianStatisticScreenState extends State<TechnicianStatisticScreen> {
  late TechnicianStatisticsBloc _bloc;
  DateTime? _selectedDate;

  @override
  void initState() {
    _bloc = featureLocator.get<TechnicianStatisticsBloc>();
    _selectedDate = DateTime.now();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bloc.add(FetchTechnicianDailyStatisticsEvent(date: _selectedDate));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: const BackTitleHeader(
        title: "Thống kê ",
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<TechnicianStatisticsBloc, TechnicianStatisticsState>(
          builder: (context, state) {
            if (state.errorMessage != null) {
              return Center(child: Text(state.errorMessage!));
            }
            List<List<double>> chartData = state.dailyStatistics
                .map((stat) =>
                    [stat.maleCount.toDouble(), stat.femaleCount.toDouble()])
                .toList();
            List<double> chartOrderData = state.orderStatistics
                .map((stat) =>
                    stat.totalHours == 0 ? 0.0 : stat.totalHours.toDouble())
                .toList();
            for (var stat in chartOrderData) {
              print('Type of totalHours: ${stat.runtimeType}');
            }
            return ListView(
              padding: EdgeInsets.zero,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: UISizes.height.h16),
                  child: UiDropdownCalendarField(
                    value: _selectedDate,
                    onChanged: (date) {
                      setState(() => _selectedDate = date);
                      _bloc.add(FetchTechnicianDailyStatisticsEvent(date: date));
                    },
                    placeholder: context.chooseTime,
                  ),
                ),
                Wrap(
                  spacing: UISizes.width.w14,
                  runSpacing: UISizes.height.h12,
                  children: [
                    TechnicianStatisticsCard(
                      title: "Số giờ làm",
                      value: state.countUserMonth?.currentMonthTotalHours ?? 0,
                      unit: "giờ",
                      comparison:
                          "So với ${state.countUserMonth?.lastMonthTotalHours ?? 0} đơn tháng trước",
                      growth: state.countUserMonth?.percentChangeDisplayText,
                      colorGrowth:
                          state.countUserMonth?.percentChangeDisplayColor,
                    ),
                    TechnicianStatisticsCard(
                      title: "Số khách hàng",
                      value: state.countClient?.currentTotalClient ?? 0,
                      unit: "Khách",
                      comparison:
                          "So với ${state.countUserMonth?.lastMonthTotalHours ?? 0} khách hàng tháng trước đó",
                      growth: state.countUserMonth?.percentChangeDisplayText,
                      colorGrowth:
                          state.countUserMonth?.percentChangeDisplayColor,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TechnicianStatisticsOrderChart(
                  dataPoints: chartOrderData,
                ),
                const SizedBox(height: 16),
                TechnicianStatisticsCustomerChart(
                  data: chartData,
                ),
                const SizedBox(height: 16),
                TechnicianStatisticsCountryChart(
                  sections:
                      // [
                      //   PieChartSection(value: 38.6, color: UIColors.orange500, title: 'Hàn Quốc'),
                      //   PieChartSection(value: 22.5, color: UIColors.primaryColor, title: 'Việt Nam'),
                      //   PieChartSection(value: 30.8, color: UIColors.green500, title: 'Hoa Kỳ'),
                      //   PieChartSection(value: 8.1, color: Color(0xFFB0BEC5), title: 'Khác'),
                      // ],
                      generateCountrySections(state.countryStatistics),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  double? checkDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }

  List<PieChartSection> generateCountrySections(
      List<TechnicianStatisticsCountryEntity>? countryStats) {
    if (countryStats == null || countryStats.isEmpty) {
      return [];
    }
    double totalCount =
        countryStats.fold(0.0, (sum, item) => sum + item.count.toDouble());
    List<Color> colors = [
      UIColors.orange500,
      UIColors.primaryColor,
      UIColors.green500,
      Color(0xFFB0BEC5),
      UIColors.blue500,
    ];
    return countryStats.asMap().entries.map((entry) {
      int index = entry.key;
      var item = entry.value;
      String title = (item.nationality == 'Other') ? 'Khác' : item.nationality;
      double value = (totalCount > 0)
          ? item.percentage.toDouble()
          : (100.0 / countryStats.length);
      Color color = colors[index % colors.length];
      return PieChartSection(value: value, color: color, title: title);
    }).toList();
  }
}
