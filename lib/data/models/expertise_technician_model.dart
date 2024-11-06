import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/technician_model.dart';

part 'expertise_technician_model.freezed.dart';
part 'expertise_technician_model.g.dart';

@freezed
class ExpertiseTechnicianModel with _$ExpertiseTechnicianModel {
  factory ExpertiseTechnicianModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'technicianId') required TechnicianModel technician,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
  }) = _ExpertiseTechnicianModel;

  factory ExpertiseTechnicianModel.fromJson(Map<String, dynamic> json) =>
      _$ExpertiseTechnicianModelFromJson(json);
}
