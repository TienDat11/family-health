import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';

part 'technician_order_model.freezed.dart';
part 'technician_order_model.g.dart';

@freezed
class TechnicianOrderModel with _$TechnicianOrderModel {
  factory TechnicianOrderModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "orderId") required OrderModel order,
    required String technicianStatus,
    @JsonKey(name: "schedule") required DateTime schedule,
    @JsonKey(name: "serveTime") required String serveTime,
    @JsonKey(name: "technicianId") required TechnicianModel technician,
  }) = _TechnicianOrderModel;

  factory TechnicianOrderModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianOrderModelFromJson(json);
}

extension TechnicianOrderModelExtension on TechnicianOrderModel {
  TechnicianOrderEntity toListEntity() {
    return TechnicianOrderEntity(
      id: id,
    );
  }
}
