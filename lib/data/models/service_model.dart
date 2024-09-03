import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';

part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
class ServiceModel with _$ServiceModel {
  factory ServiceModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'title') required String title,
    @JsonKey(name: 'description') String? thumbnail,
    @JsonKey(name: 'price') required String price,
    @JsonKey(name: 'num_of_used') required int numOfUsed,
    @JsonKey(name: 'rating') required double rating,
  }) = _ServiceModel;

  factory ServiceModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceModelFromJson(json);
}

extension ServiceModelMapper on ServiceModel {
  ServiceListEntity toEntity() {
    return ServiceListEntity(
      id: id,
      title: title,
      price: price,
      numOfUsed: numOfUsed,
      rating: rating,
    );
  }
}
