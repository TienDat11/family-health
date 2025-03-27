import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_cancel_model.freezed.dart';
part 'order_cancel_model.g.dart';

@freezed
class OrderCancelModel with _$OrderCancelModel {
  const factory OrderCancelModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'reason') required String reason,
    @JsonKey(name: 'description') required String description,
  }) = _OrderCancelModel;

  factory OrderCancelModel.fromJson(Map<String, dynamic> json) =>
      _$OrderCancelModelFromJson(json);
}
