import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';

part 'technician_service_type_model.freezed.dart';
part 'technician_service_type_model.g.dart';

@freezed
class TechnicianServiceTypeModel with _$TechnicianServiceTypeModel {
  factory TechnicianServiceTypeModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "expertiseTechnicianId") required String technicianId,
    @JsonKey(name: "serviceTypeComboPackageId")
    required ServiceOptionModel? comboPackage,
    @JsonKey(name: "serviceId") required ServiceModel? service,
    @JsonKey(name: "packageId") required PackageModel? package,
  }) = _TechnicianServiceTypeModel;

  factory TechnicianServiceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianServiceTypeModelFromJson(json);
}
