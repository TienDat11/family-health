class TechnicianStatisticsCountHourUserEntity {
  final int currentMonthTotalHours;
  final int lastMonthTotalHours;
  final int percentChangeValue;
  final String percentChangeDisplayText;
  final String percentChangeDisplayColor;

  TechnicianStatisticsCountHourUserEntity({
    required this.currentMonthTotalHours,
    required this.lastMonthTotalHours,
    required this.percentChangeValue,
    required this.percentChangeDisplayText,
    required this.percentChangeDisplayColor,
  });
}
