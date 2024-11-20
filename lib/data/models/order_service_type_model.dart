import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/service_option_model.dart';

part 'order_service_type_model.freezed.dart';
part 'order_service_type_model.g.dart';

@freezed
class OrderServiceTypeModel with _$OrderServiceTypeModel {
  factory OrderServiceTypeModel({
    @JsonKey(name: "_id") required String id,
    required String orderServiceId,
    @JsonKey(name: "serviceTypeId") required ServiceOptionModel serviceType,
    required int quantity,
  }) = _OrderServiceTypeModel;

  factory OrderServiceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$OrderServiceTypeModelFromJson(json);
}
