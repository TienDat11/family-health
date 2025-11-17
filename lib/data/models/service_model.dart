// lib/data/models/service_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
class ServiceModel with _$ServiceModel {
  factory ServiceModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'packageId') required String? packageId,
    @JsonKey(name: 'image') required String? image,
    @JsonKey(name: 'listServiceType')
    required List<ServiceOptionModel>? listServiceType,
    @JsonKey(name: 'averageStar') double? averageStar,
    @JsonKey(name: 'numberUsed') int? numberUsed,
    @JsonKey(name: 'isActivate') bool? isActivate,
    @JsonKey(name: 'createdAt') String? createdAt,
    @JsonKey(name: 'updatedAt') String? updatedAt,
  }) = _ServiceModel;

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);
}

extension ServiceModelExtension on ServiceModel {
  String? _getImageUrl(String? image) {
    return !image.isNullOrEmpty ? '${RemoteConfig().kBaseURL}/$image' : null;
  }

  PackageServiceEntity toEntity() {
    return PackageServiceEntity(
      id: id,
      title: name,
      packageId: packageId,
      thumbnail: _getImageUrl(image),
      options: (listServiceType ?? []).map((e) => e.toEntity()).toList()
        ..sort((a, b) => a.title.compareTo(b.title)),
      averageStar: averageStar ?? 0.0,
      numberUsed: numberUsed ?? 0,
      isActivate: isActivate ?? false,
    );
  }
}
