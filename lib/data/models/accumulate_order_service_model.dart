import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';

part 'accumulate_order_service_model.freezed.dart';
part 'accumulate_order_service_model.g.dart';

@freezed
class AccumulateOrderServiceModel with _$AccumulateOrderServiceModel {
  const factory AccumulateOrderServiceModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'image') required String? image,
  }) = _AccumulateOrderServiceModel;

  factory AccumulateOrderServiceModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateOrderServiceModelFromJson(json);
}

extension AccumulateHistoryModelExtension on AccumulateOrderServiceModel {
  AccumulateOrderServiceEntity toEntity() {
    return AccumulateOrderServiceEntity(
      id: id,
      name: name,
      image: image,
    );
  }
}
