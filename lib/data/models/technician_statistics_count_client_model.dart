import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/technician_statistics_count_client_entity.dart';

part 'technician_statistics_count_client_model.freezed.dart';
part 'technician_statistics_count_client_model.g.dart';

@freezed
class TechnicianStatisticsCountClientModel with _$TechnicianStatisticsCountClientModel {
  const factory TechnicianStatisticsCountClientModel({
    required int currentTotalClient,
    required int previousTotalClient,
    required int percentChangeValue,
    required PercentChangeDisplayModel percentChangeDisplay,
  }) = _TechnicianStatisticsCountClientModel;

  factory TechnicianStatisticsCountClientModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianStatisticsCountClientModelFromJson(json);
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

extension TechnicianStatisticsCountClientModelX on TechnicianStatisticsCountClientModel {
  TechnicianStatisticsCountClientEntity toEntity() {
    return TechnicianStatisticsCountClientEntity(
      currentTotalClient: currentTotalClient,
      previousTotalClient: previousTotalClient,
      percentChangeValue: percentChangeValue,
      percentChangeDisplay: PercentChangeDisplayEntity(
        value: percentChangeDisplay.value,
        color: percentChangeDisplay.color,
      ),
    );
  }
}
