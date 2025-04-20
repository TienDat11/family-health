import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package_model.dart';
import 'client_model.dart';

part 'rating_review_model.freezed.dart';
part 'rating_review_model.g.dart';

@freezed
class RatingReviewModel with _$RatingReviewModel {
  factory RatingReviewModel({
    @JsonKey(name: '_id') required String? id,
    @JsonKey(name: 'code') required String? code,
    @JsonKey(name: 'date') required String? date,
    @JsonKey(name: 'packageId') required PackageModel? packageId,
    @JsonKey(name: 'serviceId') required String? serviceId,
    @JsonKey(name: 'star') required int? star,
    @JsonKey(name: 'content') required String? content,
    @JsonKey(name: 'clientId') required ClientModel? clientId,
    @JsonKey(name: 'responseStatus') required String? responseStatus,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
  }) = _RatingReviewModel;

  factory RatingReviewModel.fromJson(Map<String, dynamic> json) =>
      _$RatingReviewModelFromJson(json);
}

extension RatingReviewModelExtension on RatingReviewModel {
  RatingEntity toEntity() {
    return RatingEntity(
      id: id ?? '',
      date: date != null ? DateTime.parse(date!) : DateTime.now(),
      monthComboId: '',
      star: star ?? 0,
      content: content ?? '',
      responseStatus: responseStatus ?? 'unknown',
      client: clientId?.toEntity() ??
          ClientEntity(
            id: '',
            username: 'Unknown',
            avatar: '',
            email: 'unknown@example.com',
            phone: '0000000000',
          ),
    );
  }
}
