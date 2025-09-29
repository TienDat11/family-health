import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/commission_layer_entity.dart';

part 'commission_layer_model.freezed.dart';
part 'commission_layer_model.g.dart';

@freezed
class CommissionLayerModel with _$CommissionLayerModel {
  const factory CommissionLayerModel({
    @JsonKey(name: '_id') required String id,
    required int layer,
    @JsonKey(name: 'commissionAmount') required num amount,
    @JsonKey(name: 'otherType') String? otherType,
    @JsonKey(name: 'isActivate') bool? isActivate,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
  }) = _CommissionLayerModel;

  factory CommissionLayerModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionLayerModelFromJson(json);
}

extension CommissionLayerModelX on CommissionLayerModel {
  CommissionLayerEntity toEntity() => CommissionLayerEntity(
    id: id,
    layer: layer,
    amount: amount,
  );
}

@freezed
class CommissionLayerListModel with _$CommissionLayerListModel {
  const factory CommissionLayerListModel({
    required int total,
    required List<CommissionLayerModel> data,
  }) = _CommissionLayerListModel;

  factory CommissionLayerListModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionLayerListModelFromJson(json);
}

extension CommissionLayerListModelX on CommissionLayerListModel {
  List<CommissionLayerEntity> toEntities() {
    final items = data.map((e) => e.toEntity()).toList();
    items.sort((a, b) => a.layer.compareTo(b.layer));
    return items;
  }
}
