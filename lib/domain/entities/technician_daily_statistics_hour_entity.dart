class TechnicianDailyStatisticsHourEntity {
  final DateTime date;
  final int totalHours;
  final String dayOfWeek;
  final int dayOrder;

  TechnicianDailyStatisticsHourEntity({
    required this.date,
    required this.totalHours,
    required this.dayOfWeek,
    required this.dayOrder,
  });
}
