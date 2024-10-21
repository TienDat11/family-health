import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/service_option_model.dart';

part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
class ServiceModel with _$ServiceModel {
  factory ServiceModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'packageId') required String packageId,
    @JsonKey(name: 'image') required String? image,
    @JsonKey(name: 'listServiceType')
    required List<ServiceOptionModel>? listServiceType,
  }) = _ServiceModel;

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);
}
