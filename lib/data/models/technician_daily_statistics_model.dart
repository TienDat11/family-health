import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_entity.dart';

part 'technician_daily_statistics_model.freezed.dart';
part 'technician_daily_statistics_model.g.dart';

@freezed
class TechnicianDailyStatisticsModel with _$TechnicianDailyStatisticsModel {
  const factory TechnicianDailyStatisticsModel({
    required String day,
    required int countUserMale,
    required int countUserFemale,
    required String daysOfWeek,
    required int dayOrder,
  }) = _TechnicianDailyStatisticsModel;

  factory TechnicianDailyStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianDailyStatisticsModelFromJson(json);
}

extension TechnicianDailyStatisticsModelExtension
    on TechnicianDailyStatisticsModel {
  TechnicianDailyStatisticsEntity toEntity() {
    return TechnicianDailyStatisticsEntity(
      date: DateTime.parse(day),
      maleCount: countUserMale,
      femaleCount: countUserFemale,
      dayOfWeek: daysOfWeek,
      dayOrder: dayOrder,
    );
  }
}
