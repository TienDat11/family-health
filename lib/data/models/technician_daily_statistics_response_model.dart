import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/technician_daily_statistics_model.dart';

part 'technician_daily_statistics_response_model.freezed.dart';
part 'technician_daily_statistics_response_model.g.dart';

@freezed
class TechnicianDailyStatisticsResponseModel
    with _$TechnicianDailyStatisticsResponseModel {
  const factory TechnicianDailyStatisticsResponseModel({
    required List<TechnicianDailyStatisticsModel> data,
  }) = _TechnicianDailyStatisticsResponseModel;

  factory TechnicianDailyStatisticsResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$TechnicianDailyStatisticsResponseModelFromJson(json);
}
