import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/service_model.dart';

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
