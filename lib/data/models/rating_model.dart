import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating_model.freezed.dart';
part 'rating_model.g.dart';

@freezed
class RatingModel with _$RatingModel {
  factory RatingModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    required DateTime date,
    required String packageId,
    required String? monthComboId,
    required String? serviceId,
    required int star,
    required String content,
    required String clientId,
    required String responseStatus,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: '__v') required int version,
  }) = _RatingModel;

  factory RatingModel.fromJson(Map<String, dynamic> json) =>
      _$RatingModelFromJson(json);
}
