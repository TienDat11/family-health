import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/client_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';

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
    required bool isFavorite,
    @JsonKey(name: 'uuId') required String? uuId,
    @JsonKey(name: 'technicianName') String? technicianName,
    @JsonKey(name: 'userId') required ClientModel user,
    @JsonKey(name: 'packageId') required PackageOrString package,
    @JsonKey(name: 'expertiseTechnicianId') ExpertiseTechnicianModel? expertiseTechnicianId,
    @JsonKey(name: 'monthComboId') ComboModel? monthComboId,
    @JsonKey(name: 'type', fromJson: _typeFromJson) FavouriteType? type,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: '__v') required int v,
  }) = _FavoriteData;

  factory FavoriteData.fromJson(Map<String, dynamic> json) =>
      _$FavoriteDataFromJson(json);
}

FavouriteType? _typeFromJson(String? value) {
  if (value == null) return null;
  try {
    return FavouriteTypeX.fromJson(value);
  } catch (e) {
    return null;
  }
}

extension FavoriteResponseMapper on FavoriteResponse {
  FavouriteCheckEntity toCheckEntity() {
    return FavouriteCheckEntity(
      isFavourite: total > 0,
      favourites: data.isNotEmpty ? data.first.toEntity() : null,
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
        expertiseTechnicianId: expertiseTechnicianId?.toEntity(),
        monthComboId: monthComboId?.toEntity(),
        type: type,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
