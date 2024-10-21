import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_option_model.freezed.dart';
part 'service_option_model.g.dart';

@freezed
class ServiceOptionModel with _$ServiceOptionModel {
  factory ServiceOptionModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'serviceId') required String serviceId,
    @JsonKey(name: 'price') required int price,
    @JsonKey(name: 'discount') required int discount,
  }) = _ServiceOptionModel;

  factory ServiceOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceOptionModelFromJson(json);
}
