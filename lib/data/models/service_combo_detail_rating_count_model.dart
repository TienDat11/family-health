import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/responses/service_combo_detail_rating_count_response.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';

part 'service_combo_detail_rating_count_model.freezed.dart';
part 'service_combo_detail_rating_count_model.g.dart';

@freezed
class ServiceComboDetailRatingCountModel with _$ServiceComboDetailRatingCountModel {
  factory ServiceComboDetailRatingCountModel({
    @JsonKey(name: 'star') required int star,
    @JsonKey(name: 'count') required int count,
  }) = _ServiceComboDetailRatingCountModel;

  factory ServiceComboDetailRatingCountModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceComboDetailRatingCountModelFromJson(json);
}

@freezed
class ServiceComboDetailRatingCountResponseModel with _$ServiceComboDetailRatingCountResponseModel {
  factory ServiceComboDetailRatingCountResponseModel({
    @JsonKey(name: 'data') required List<ServiceComboDetailRatingCountModel> data,
  }) = _ServiceComboDetailRatingCountResponseModel;

  factory ServiceComboDetailRatingCountResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceComboDetailRatingCountResponseModelFromJson(json);
}

extension ServiceComboDetailRatingCountModelExtension on ServiceComboDetailRatingCountModel {
  ServiceComboDetailRatingCountEntity toEntity() {
    return ServiceComboDetailRatingCountEntity(
      star: star,
      count: count,
    );
  }
}

extension ServiceComboDetailRatingCountResponseModelExtension on ServiceComboDetailRatingCountResponseModel {
  ServiceComboDetailRatingCountResponse toEntity() {
    return ServiceComboDetailRatingCountResponse(
      data: data.map((model) => model.toEntity()).toList(),
    );
  }
}