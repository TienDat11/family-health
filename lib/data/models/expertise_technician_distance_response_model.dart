import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/expertise_technician_distance_model.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_response_entity.dart';

part 'expertise_technician_distance_response_model.freezed.dart';
part 'expertise_technician_distance_response_model.g.dart';

@freezed
class ExpertiseTechnicianDistanceResponseModel with _$ExpertiseTechnicianDistanceResponseModel {
  factory ExpertiseTechnicianDistanceResponseModel({
    @JsonKey(name: 'total') required int total,
    @JsonKey(name: 'data') required List<ExpertiseTechnicianDistanceModel> data,
  }) = _ExpertiseTechnicianDistanceResponseModel;

  factory ExpertiseTechnicianDistanceResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ExpertiseTechnicianDistanceResponseModelFromJson(json);
}

extension ExpertiseTechnicianDistanceResponseModelExtension on ExpertiseTechnicianDistanceResponseModel {
  ExpertiseTechnicianDistanceResponseEntity toEntity() {
    return ExpertiseTechnicianDistanceResponseEntity(
      total: total,
      data: data.map((item) => item.toEntity()).toList(),
    );
  }
} 