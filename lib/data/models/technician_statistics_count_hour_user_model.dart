import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/technician_statistics_count_hour_user_entity.dart';

part 'technician_statistics_count_hour_user_model.freezed.dart';
part 'technician_statistics_count_hour_user_model.g.dart';

@freezed
class TechnicianStatisticsCountHourUserModel
    with _$TechnicianStatisticsCountHourUserModel {
  const factory TechnicianStatisticsCountHourUserModel({
    required int currentMonthTotalHours,
    required int lastMonthTotalHours,
    required int percentChangeValue,
    required PercentChangeDisplayModel percentChangeDisplay,
  }) = _TechnicianStatisticsCountHourUserModel;

  factory TechnicianStatisticsCountHourUserModel.fromJson(
      Map<String, dynamic> json) =>
      _$TechnicianStatisticsCountHourUserModelFromJson(json);
}

@freezed
class PercentChangeDisplayModel with _$PercentChangeDisplayModel {
  const factory PercentChangeDisplayModel({
    required String value,
    required String color,
  }) = _PercentChangeDisplayModel;

  factory PercentChangeDisplayModel.fromJson(Map<String, dynamic> json) =>
      _$PercentChangeDisplayModelFromJson(json);
}

extension TechnicianStatisticsCountHourUserModelX
on TechnicianStatisticsCountHourUserModel {
  TechnicianStatisticsCountHourUserEntity toEntity() {
    return TechnicianStatisticsCountHourUserEntity(
      currentMonthTotalHours: currentMonthTotalHours,
      lastMonthTotalHours: lastMonthTotalHours,
      percentChangeValue: percentChangeValue,
      percentChangeDisplayText: percentChangeDisplay.value,
      percentChangeDisplayColor: percentChangeDisplay.color,
    );
  }
}
