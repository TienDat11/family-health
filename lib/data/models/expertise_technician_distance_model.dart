import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';

part 'expertise_technician_distance_model.freezed.dart';
part 'expertise_technician_distance_model.g.dart';

@freezed
class ExpertiseTechnicianDistanceModel with _$ExpertiseTechnicianDistanceModel {
  factory ExpertiseTechnicianDistanceModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'technicianId') required TechnicianModel technician,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
    @JsonKey(name: "listServiceTypeTechnician")
    List<TechnicianServiceTypeModel>? technicianServices,
    @JsonKey(name: 'unit') required String unit,
    @JsonKey(name: 'distance') required double distance,
  }) = _ExpertiseTechnicianDistanceModel;

  factory ExpertiseTechnicianDistanceModel.fromJson(Map<String, dynamic> json) =>
      _$ExpertiseTechnicianDistanceModelFromJson(json);
}

extension ExpertiseTechnicianDistanceModelExtension on ExpertiseTechnicianDistanceModel {
  DateTime get createdAtDateTime =>
      DateTime.parse(createdAt ?? DateTime.now().toIso8601String());

  DateTime get updatedAtDateTime =>
      DateTime.parse(updatedAt ?? DateTime.now().toIso8601String());

    ExpertiseTechnicianDistanceEntity toEntity() {
    return ExpertiseTechnicianDistanceEntity(
      id: id,
      technician: technician.toListEntity(),
      updatedAt: updatedAtDateTime,
      createdAt: createdAtDateTime,
      unit: unit,
      distance: distance,
    );
  }
} 