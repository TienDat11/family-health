import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/commission_tier_entity.dart';

part 'commission_model.freezed.dart';
part 'commission_model.g.dart';

@freezed
class CommissionItemModel with _$CommissionItemModel {
  const factory CommissionItemModel({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'from') required int from,
    @JsonKey(name: 'to') int? to,
    @JsonKey(name: 'percent') required num percent,
    @JsonKey(name: 'point') num? point,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
    @JsonKey(name: '__v') int? v,
  }) = _CommissionItemModel;

  factory CommissionItemModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionItemModelFromJson(json);
}

@freezed
class CommissionListModel with _$CommissionListModel {
  const factory CommissionListModel({
    @JsonKey(name: 'total') int? total,
    @JsonKey(name: 'data') required List<CommissionItemModel> data,
  }) = _CommissionListModel;

  factory CommissionListModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionListModelFromJson(json);
}

extension CommissionModelMapper on CommissionItemModel {
  CommissionTierEntity toEntity() => CommissionTierEntity(
    from: from,
    to: to,
    value: percent,
  );
}

extension CommissionListModelMapper on CommissionListModel {
  List<CommissionTierEntity> toEntities() =>
      data.map((e) => e.toEntity()).toList()
        ..sort((a, b) => a.from.compareTo(b.from));
}