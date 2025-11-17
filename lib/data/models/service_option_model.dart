// lib/data/models/service_option_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/service_entity.dart';

part 'service_option_model.freezed.dart';
part 'service_option_model.g.dart';

@freezed
class ServiceOptionModel with _$ServiceOptionModel {
  factory ServiceOptionModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'serviceId') required String? serviceId,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'percent') int? percent,
    @JsonKey(name: 'discount') int? discount,
    @JsonKey(name: 'type') required String? type,
  }) = _ServiceOptionModel;

  factory ServiceOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceOptionModelFromJson(json);
}

extension ServiceOptionModelExtension on ServiceOptionModel {
  PackageServiceOptionEntity toEntity() {
    return PackageServiceOptionEntity(
      id: id,
      serviceId: serviceId,
      title: name,
      discount: discount ?? 0,
      price: price ?? 0,
      percent: percent ?? 0,
    );
  }
}
