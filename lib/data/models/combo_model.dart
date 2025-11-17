// lib/data/models/combo_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/combo_package_model.dart';
import 'package:glasses/data/models/list_rating_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'combo_model.freezed.dart';
part 'combo_model.g.dart';

@freezed
class ComboModel with _$ComboModel {
  factory ComboModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'numberUse') required int? numberUse,
    @JsonKey(name: 'usageTime') required int? usageTime,
    @JsonKey(name: 'percent') required int? percent,
    @JsonKey(name: 'pointChangeVoucher') int? pointChangeVoucher,
    @JsonKey(name: 'isActivate') required bool? isActivate,
    @JsonKey(name: 'area') required String? area,
    @JsonKey(name: 'description') required String? description,
    @JsonKey(name: 'maxPrice') int? maxPrice,
    @JsonKey(name: 'averageStar') double? averageStar,
    @JsonKey(name: 'countRating') int? countRating,
    @JsonKey(name: 'numberPurchased') int? numberPurchased,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
    @JsonKey(name: 'image') required String? image,
    @JsonKey(name: 'packageId') required PackageOrString? package,
    @JsonKey(name: 'listComboPackage')
    required List<ComboPackageModel>? listComboPackage,
    @JsonKey(name: 'listRating') List<ListRatingModel>? listRating,
    @JsonKey(name: 'listService') List<ServiceModel>? listService,
  }) = _ComboModel;

  factory ComboModel.fromJson(Map<String, dynamic> json) =>
      _$ComboModelFromJson(json);
}

extension ComboModelExtension on ComboModel {
  String? _getImageUrl(String? image) {
    return !image.isNullOrEmpty ? '${RemoteConfig().kBaseURL}/$image' : null;
  }

  ComboListEntity toListEntity() {
    return ComboListEntity(
      id: id,
      thumbnail: _getImageUrl(image),
      title: name,
      price: (maxPrice ?? 0).toString(),
      numOfUsed: numberUse ?? 0,
      numOfMinutes: usageTime ?? 0,
      packages: (listComboPackage ?? []).map((e) => e.toEntity()).toList()
        ..sort((a, b) => a.title.compareTo(b.title)),
      rating: averageStar ?? 0.0,
      countRating: countRating ?? 0,
    );
  }

  ComboEntity toEntity() {
    final ServiceEntity? serviceEntity = package?.packageModel?.toEntity();
    final rootServices = (listService ?? []).map((e) => e.toEntity()).toList()
      ..sort((a, b) => a.title.compareTo(b.title));

    final comboServices = (serviceEntity?.packages.isNotEmpty ?? false)
        ? serviceEntity!.packages
        : rootServices;

    final allRatings = package?.packageModel?.listRating ?? listRating ?? [];

    return ComboEntity(
      id: id,
      thumbnail: _getImageUrl(image),
      title: name,
      description: description ?? Constants.kEmpty,
      numOfUsed: numberUse ?? 0,
      usageTime: usageTime ?? 0,
      rating: averageStar ?? 0.0,
      countRating: countRating ?? 0,
      packages: (listComboPackage ?? []).map((e) => e.toEntity()).toList()
        ..sort((a, b) => a.title.compareTo(b.title)),
      service: serviceEntity,
      surcharges: serviceEntity?.surcharges ?? [],
      listRatings: (allRatings).map((r) => r.toEntity()).toList(),
      comboServices: comboServices,
      rawPackageId: package?.packageId,
    );
  }
}
