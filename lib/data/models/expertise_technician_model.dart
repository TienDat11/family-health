import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';

part 'expertise_technician_model.freezed.dart';
part 'expertise_technician_model.g.dart';

@freezed
class ExpertiseTechnicianModel with _$ExpertiseTechnicianModel {
  factory ExpertiseTechnicianModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'technicianId') required TechnicianModel technician,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
    @JsonKey(name: "listServiceTypeTechnician")
    required List<TechnicianServiceTypeModel>? technicianServices,
  }) = _ExpertiseTechnicianModel;

  factory ExpertiseTechnicianModel.fromJson(Map<String, dynamic> json) =>
      _$ExpertiseTechnicianModelFromJson(json);
}

extension ExpertiseTechnicianModelExtension on ExpertiseTechnicianModel {
  DateTime get createdAtDateTime =>
      DateTime.parse(createdAt ?? DateTime.now().toIso8601String());

  DateTime get updatedAtDateTime =>
      DateTime.parse(updatedAt ?? DateTime.now().toIso8601String());

  ExpertiseTechnicianEntity toEntity() {
    return ExpertiseTechnicianEntity(
      id: id,
      technician: technician.toListEntity(),
      updatedAt: updatedAtDateTime,
      createdAt: createdAtDateTime,
    );
  }
}
