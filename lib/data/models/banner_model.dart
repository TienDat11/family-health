import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'banner_model.freezed.dart';
part 'banner_model.g.dart';

@freezed
class BannerModel with _$BannerModel {
  factory BannerModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'endDate') required String? endDate,
    @JsonKey(name: 'status') required bool status,
    @JsonKey(name: 'image') required String image,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
  }) = _BannerModel;

  factory BannerModel.fromJson(Map<String, dynamic> json) =>
      _$BannerModelFromJson(json);
}

extension BannerModelMapper on BannerModel {
  String _getImageUrl(String image) {
    return '${RemoteConfig().kBaseURL}/$image';
  }

  BannerEntity toEntity() {
    return BannerEntity(
      id: id,
      status: status,
      thumbnail: _getImageUrl(image),
    );
  }
}
