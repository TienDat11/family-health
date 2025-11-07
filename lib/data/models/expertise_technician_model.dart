import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';

part 'expertise_technician_model.freezed.dart';
part 'expertise_technician_model.g.dart';

class ExpertiseTechnicianModelOrIdConverter
    extends ModelOrIdConverter<ExpertiseTechnicianModel> {
  const ExpertiseTechnicianModelOrIdConverter()
      : super(ExpertiseTechnicianModel.fromJson);
}

@freezed
class ExpertiseTechnicianModel with _$ExpertiseTechnicianModel {
  factory ExpertiseTechnicianModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'technicianId')
    @TechnicianModelOrIdConverter()
    required ModelOrId<TechnicianModel>? technician,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
    @JsonKey(name: "listServiceTypeTechnician")
    List<TechnicianServiceTypeModel>? technicianServices,
  }) = _ExpertiseTechnicianModel;

  factory ExpertiseTechnicianModel.fromJson(Map<String, dynamic> json) =>
      _$ExpertiseTechnicianModelFromJson(json);
}

extension ExpertiseTechnicianModelExtension on ExpertiseTechnicianModel {
  DateTime get createdAtDateTime =>
      DateTime.parse(createdAt ?? DateTime.now().toIso8601String());

  DateTime get updatedAtDateTime =>
      DateTime.parse(updatedAt ?? DateTime.now().toIso8601String());

  ExpertiseTechnicianEntity? toEntity() {
    final techModel = technician?.model;
    if (techModel == null) {
      return null;
    }

    return ExpertiseTechnicianEntity(
      id: id,
      technician: techModel.toListEntity(),
      updatedAt: updatedAtDateTime,
      createdAt: createdAtDateTime,
    );
  }
}
