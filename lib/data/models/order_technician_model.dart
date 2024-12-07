import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/technician_model.dart';

part 'order_technician_model.freezed.dart';
part 'order_technician_model.g.dart';

@freezed
class OrderTechnicianModel with _$OrderTechnicianModel {
  factory OrderTechnicianModel({
    @JsonKey(name: "_id") required String id,
    required String technicianStatus,
    @JsonKey(name: "schedule") required DateTime schedule,
    @JsonKey(name: "serveTime") required String serveTime,
    @JsonKey(name: "technicianId") required TechnicianModelOrString technician,
  }) = _OrderTechnicianModel;

  factory OrderTechnicianModel.fromJson(Map<String, dynamic> json) =>
      _$OrderTechnicianModelFromJson(json);
}
