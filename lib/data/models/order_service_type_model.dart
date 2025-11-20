import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_technician_model.dart';
import 'package:glasses/data/models/service_option_model.dart';

part 'order_service_type_model.freezed.dart';
part 'order_service_type_model.g.dart';

@freezed
class OrderServiceTypeModel with _$OrderServiceTypeModel {
  factory OrderServiceTypeModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "orderServiceId") required String? orderServiceId,
    @JsonKey(name: "serviceTypeId") required ServiceOptionModel? serviceType,
    @JsonKey(name: "quantity") required int quantity,
    @JsonKey(name: "listOrderTechnician")
    required List<OrderTechnicianModel>? orderTechnicians,
    @JsonKey(name: "schedule") String? schedule,
    @JsonKey(name: "serveTime") String? serveTime,
  }) = _OrderServiceTypeModel;

  factory OrderServiceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$OrderServiceTypeModelFromJson(json);
}
