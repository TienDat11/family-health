import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/faq_category_entity.dart';

part 'faq_category_model.freezed.dart';
part 'faq_category_model.g.dart';

@freezed
class FaqCategoryModel with _$FaqCategoryModel {
  const factory FaqCategoryModel({
    @JsonKey(name: '_id') required String id,
    required String name,
    String? createdAt,
    String? updatedAt,
    int? v,
  }) = _FaqCategoryModel;

  factory FaqCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$FaqCategoryModelFromJson(json);
}

extension FaqCategoryModelX on FaqCategoryModel {
  FaqCategoryEntity toEntity() {
    return FaqCategoryEntity(
      id: id,
      name: name,
    );
  }
}

@freezed
class FaqCategoriesResponse with _$FaqCategoriesResponse {
  const factory FaqCategoriesResponse({
    required int total,
    required List<FaqCategoryModel> data,
  }) = _FaqCategoriesResponse;

  factory FaqCategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$FaqCategoriesResponseFromJson(json);
}
