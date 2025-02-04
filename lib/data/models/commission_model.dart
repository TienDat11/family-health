import 'package:freezed_annotation/freezed_annotation.dart';

part 'commission_model.freezed.dart';
part 'commission_model.g.dart';

@freezed
class CommissionModel with _$CommissionModel {
  const factory CommissionModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'from') required int from,
    @JsonKey(name: 'to') required int to,
    @JsonKey(name: 'percent') required int percent,
    @JsonKey(name: 'point') required int point,
    @JsonKey(name: 'type') required String type,
  }) = _CommissionModel;

  factory CommissionModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionModelFromJson(json);
}
