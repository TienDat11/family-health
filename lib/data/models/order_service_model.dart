import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_type_model.dart';
import 'package:glasses/data/models/order_technician_model.dart';
import 'package:glasses/data/models/service_model.dart';

part 'order_service_model.freezed.dart';
part 'order_service_model.g.dart';

@freezed
class OrderServiceModel with _$OrderServiceModel {
  factory OrderServiceModel({
    @JsonKey(name: "_id") required String id,
    required String orderPackageId,
    @JsonKey(name: "schedule") required DateTime schedule,
    @JsonKey(name: "serveTime") required String serveTime,
    @JsonKey(name: "orderTechnicianId")
    required OrderTechnicianModel orderTechnician,
    @JsonKey(name: "serviceId") required ServiceModel service,
    @JsonKey(name: "listOrderServiceType")
    required List<OrderServiceTypeModel> listOrderServiceType,
  }) = _OrderServiceModel;

  factory OrderServiceModel.fromJson(Map<String, dynamic> json) =>
      _$OrderServiceModelFromJson(json);
}
