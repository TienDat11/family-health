import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/promotion_entity.dart';

part 'promotion_model.freezed.dart';
part 'promotion_model.g.dart';

@freezed
class PromotionModel with _$PromotionModel {
  const factory PromotionModel({
    @JsonKey(name: '_id') required String id,
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    required bool isActive,
    required String background,
    required DateTime createdAt,
    required DateTime updatedAt,
    required List<ListContentModel> listContent,
  }) = _PromotionModel;

  factory PromotionModel.fromJson(Map<String, dynamic> json) =>
      _$PromotionModelFromJson(json);
}

@freezed
class ListContentModel with _$ListContentModel {
  const factory ListContentModel({
    @JsonKey(name: '_id') required String id,
    required String promotionId,
    required String description,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ListContentModel;

  factory ListContentModel.fromJson(Map<String, dynamic> json) =>
      _$ListContentModelFromJson(json);
}

extension PromotionModelX on PromotionModel {
  PromotionEntity toEntity() {
    return PromotionEntity(
      id: id,
      title: title,
      startDate: startDate,
      endDate: endDate,
      isActive: isActive,
      background: background,
      listContentDescriptions: listContent.map((e) => e.description).toList(),
    );
  }
}
