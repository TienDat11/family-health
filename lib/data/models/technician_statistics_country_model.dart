import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';

part 'technician_statistics_country_model.freezed.dart';
part 'technician_statistics_country_model.g.dart';

@freezed
class TechnicianStatisticsCountryModel with _$TechnicianStatisticsCountryModel {
  const factory TechnicianStatisticsCountryModel({
    required String nationality,
    required int count,
    required int percentage,
  }) = _TechnicianStatisticsCountryModel;

  factory TechnicianStatisticsCountryModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianStatisticsCountryModelFromJson(json);
}

@freezed
class TechnicianStatisticsCountryModelResponseModel with _$TechnicianStatisticsCountryModelResponseModel {
  const factory TechnicianStatisticsCountryModelResponseModel({
    required List<TechnicianStatisticsCountryModel> data,
  }) = _TechnicianStatisticsCountryModelResponseModel;

  factory TechnicianStatisticsCountryModelResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianStatisticsCountryModelResponseModelFromJson(json);
}

extension TechnicianStatisticsCountryModelExtension on TechnicianStatisticsCountryModel {
  TechnicianStatisticsCountryEntity toEntity() {
    return TechnicianStatisticsCountryEntity(
      nationality: nationality,
      count: count,
      percentage: percentage,
    );
  }
}
