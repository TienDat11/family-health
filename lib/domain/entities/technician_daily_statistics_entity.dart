class TechnicianDailyStatisticsEntity {
  final DateTime date;
  final int maleCount;
  final int femaleCount;
  final String dayOfWeek;
  final int dayOrder;

  TechnicianDailyStatisticsEntity({
    required this.date,
    required this.maleCount,
    required this.femaleCount,
    required this.dayOfWeek,
    required this.dayOrder,
  });
}
