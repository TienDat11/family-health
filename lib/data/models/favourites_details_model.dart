import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/client_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
part 'favourites_details_model.freezed.dart';
part 'favourites_details_model.g.dart';

@freezed
class FavoriteResponse with _$FavoriteResponse {
  const factory FavoriteResponse({
    required int total,
    required List<FavoriteData> data,
  }) = _FavoriteResponse;

  factory FavoriteResponse.fromJson(Map<String, dynamic> json) =>
      _$FavoriteResponseFromJson(json);
}

@freezed
class FavoriteData with _$FavoriteData {
  @JsonSerializable(explicitToJson: true)
  const factory FavoriteData({
    @JsonKey(name: '_id') required String id,
    required String uuId,
    required bool isFavorite,
    @JsonKey(name: 'userId') required ClientModel user,
    @JsonKey(name: 'packageId') required PackageOrString package,
    String? expertiseTechnicianId,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: '__v') required int v,
  }) = _FavoriteData;

  factory FavoriteData.fromJson(Map<String, dynamic> json) =>
      _$FavoriteDataFromJson(json);
}

extension FavoriteResponseMapper on FavoriteResponse {
  FavouriteCheckEntity toCheckEntity() {
    return FavouriteCheckEntity(
      isFavourite: total > 0,
      favourites: data.first.toEntity(),
    );
  }

  List<FavouriteEntity> toEntities() =>
      data.map((item) => item.toEntity()).toList();
}

extension FavoriteDataMapper on FavoriteData {
  FavouriteEntity toEntity() => FavouriteEntity(
        id: id,
        uuId: uuId,
        isFavourite: isFavorite,
        user: user.toEntity(),
        service: package.packageModel?.toEntity(),
        expertiseTechnicianId: expertiseTechnicianId,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
