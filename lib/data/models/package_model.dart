import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'package_model.freezed.dart';
part 'package_model.g.dart';

@freezed
class PackageModel with _$PackageModel {
  factory PackageModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'percent') required int? percent,
    @JsonKey(name: 'area') required String? area,
    @JsonKey(name: 'note') required String? note,
    @JsonKey(name: 'isActivate') required bool? isActivate,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
    @JsonKey(name: 'image') required String? image,
    @JsonKey(name: 'listService') required List<ServiceModel>? listService,
  }) = _PackageModel;

  factory PackageModel.fromJson(Map<String, dynamic> json) =>
      _$PackageModelFromJson(json);
}

extension PackageModelExtension on PackageModel {
  String? _getImageUrl(String? image) {
    return !image.isNullOrEmpty ? '${RemoteConfig().kBaseURL}/$image' : null;
  }

  ServiceListEntity toEntity() {
    return ServiceListEntity(
      id: id,
      thumbnail: _getImageUrl(image),
      title: name,
      price: "0",
      numOfUsed: 0,
      rating: 0,
    );
  }
}
