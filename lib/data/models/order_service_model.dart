import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_type_model.dart';
import 'package:glasses/data/models/order_technician_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/service_model.dart';

part 'order_service_model.freezed.dart';
part 'order_service_model.g.dart';

@freezed
class OrderServiceModel with _$OrderServiceModel {
  factory OrderServiceModel({
    required String id,
    required String orderId,
    @JsonKey(name: "serviceId") required ServiceModel service,
    @JsonKey(name: "package") required PackageModel package,
    required List<OrderTechnicianModel> listOrderTechnician,
    required List<OrderServiceTypeModel> listOrderServiceType,
  }) = _OrderServiceModel;

  factory OrderServiceModel.fromJson(Map<String, dynamic> json) =>
      _$OrderServiceModelFromJson(json);
}
