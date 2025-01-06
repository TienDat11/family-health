import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/package_model.dart';

part 'technician_order_package_model.freezed.dart';
part 'technician_order_package_model.g.dart';

@freezed
class TechnicianOrderPackageModel with _$TechnicianOrderPackageModel {
  factory TechnicianOrderPackageModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "orderId") required String orderId,
    @JsonKey(name: "packageId") required PackageModel? package,
    @JsonKey(name: "isNumberLucky") required bool isNumberLucky,
    @JsonKey(name: "voucherId") required String? voucherId,
    @JsonKey(name: "createdAt") required DateTime? createdAt,
    @JsonKey(name: "listOrderService")
    required List<OrderServiceModel>? orderServices,
  }) = _TechnicianOrderPackageModel;

  factory TechnicianOrderPackageModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianOrderPackageModelFromJson(json);
}
