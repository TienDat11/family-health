import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';

part 'accumulate_order_model.freezed.dart';
part 'accumulate_order_model.g.dart';

@freezed
class AccumulateOrderModel with _$AccumulateOrderModel {
  const factory AccumulateOrderModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'code') required String code,
  }) = _AccumulateOrderModel;

  factory AccumulateOrderModel.fromJson(Map<String, dynamic> json) =>
      _$AccumulateOrderModelFromJson(json);
}

extension AccumulateOrderModelExtension on AccumulateOrderModel {
  AccumulateOrderEntity toEntity() {
    return AccumulateOrderEntity(
      id: id,
      code: code,
    );
  }
}
