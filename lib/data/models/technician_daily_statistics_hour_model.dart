import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_hour_entity.dart';

part 'technician_daily_statistics_hour_model.freezed.dart';
part 'technician_daily_statistics_hour_model.g.dart';

@freezed
class TechnicianDailyStatisticsHourModel with _$TechnicianDailyStatisticsHourModel {
  const factory TechnicianDailyStatisticsHourModel({
    required String day,
    required int totalHours,
    required String daysOfWeek,
    required int dayOrder,
  }) = _TechnicianDailyStatisticsHourModel;

  factory TechnicianDailyStatisticsHourModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianDailyStatisticsHourModelFromJson(json);
}

@freezed
class TechnicianDailyStatisticsHourResponseModel with _$TechnicianDailyStatisticsHourResponseModel {
  const factory TechnicianDailyStatisticsHourResponseModel({
    required List<TechnicianDailyStatisticsHourModel> data,
    required DateTime startDate,
    required DateTime endDate,
  }) = _TechnicianDailyStatisticsHourResponseModel;

  factory TechnicianDailyStatisticsHourResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianDailyStatisticsHourResponseModelFromJson(json);
}

extension TechnicianDailyStatisticsHourModelExtension on TechnicianDailyStatisticsHourModel {
  TechnicianDailyStatisticsHourEntity toEntity() {
    return TechnicianDailyStatisticsHourEntity(
      date: DateTime.parse(day),
      totalHours: totalHours,
      dayOfWeek: daysOfWeek,
      dayOrder: dayOrder,
    );
  }
}
