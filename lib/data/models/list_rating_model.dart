import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'list_rating_model.freezed.dart';
part 'list_rating_model.g.dart';

@freezed
class ListRatingModel with _$ListRatingModel {
  factory ListRatingModel({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'date') String? date,
    @JsonKey(name: 'monthComboId') String? monthComboId,
    @JsonKey(name: 'packageId') String? packageId,
    @JsonKey(name: 'serviceId') String? serviceId,
    @JsonKey(name: 'star') int? star,
    @JsonKey(name: 'content') String? content,
    @JsonKey(name: 'clientId') ListRatingClientModelOrId? clientId,
    @JsonKey(name: 'responseStatus') String? responseStatus,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
  }) = _ListRatingModel;

  factory ListRatingModel.fromJson(Map<String, dynamic> json) =>
      _$ListRatingModelFromJson(json);
}

extension ListRatingModelExtension on ListRatingModel {
  RatingEntity toEntity() {
    if (id == null || date == null || clientId == null) {
      throw Exception('Missing required fields in ListRatingModel');
    }

    return RatingEntity(
      id: id!,
      date: DateTime.tryParse(date!) ?? DateTime.now(),
      monthComboId: monthComboId ?? '',
      star: star ?? Constants.zero,
      content: content ?? '',
      client: (clientId?.id != null)
          ? null
          : ClientEntity(
              id: clientId!.model!.id,
              username: clientId!.model!.username ?? '',
              avatar: (clientId!.model!.avatar.isNullOrEmpty)
                  ? null
                  : '${RemoteConfig().kBaseURL}/${clientId!.model!.avatar}',
              email: clientId!.model!.email ?? '',
              phone: clientId!.model!.phone ?? '',
            ),
      responseStatus: responseStatus ?? "error",
    );
  }
}

@freezed
class ListRatingClientModel with _$ListRatingClientModel {
  factory ListRatingClientModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'username') String? username,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'phone') String? phone,
    @JsonKey(name: 'avatar') String? avatar,
    @JsonKey(name: 'role') String? role,
    @JsonKey(name: 'isVerify') bool? isVerify,
    @JsonKey(name: 'gender') String? gender,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
    @JsonKey(name: 'lastLogin') String? lastLogin,
    @JsonKey(name: 'statusAccount') String? statusAccount,
  }) = _ListRatingClientModel;

  factory ListRatingClientModel.fromJson(Map<String, dynamic> json) =>
      _$ListRatingClientModelFromJson(json);
}
