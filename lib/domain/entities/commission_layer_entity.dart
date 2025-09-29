import 'package:freezed_annotation/freezed_annotation.dart';

part 'commission_layer_entity.freezed.dart';

@freezed
class CommissionLayerEntity with _$CommissionLayerEntity {
  const factory CommissionLayerEntity({
    required String id,
    required int layer,
    required num amount,
  }) = _CommissionLayerEntity;
}
