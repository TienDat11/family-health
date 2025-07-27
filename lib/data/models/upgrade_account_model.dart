import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';

part 'upgrade_account_model.freezed.dart';
part 'upgrade_account_model.g.dart';

@freezed
class UpgradeAccountModel with _$UpgradeAccountModel {
  const factory UpgradeAccountModel({
    @JsonKey(name: '_id') required String id,
    required String title,
    required int curcy,
    required bool isPropose,
    required String packageType,
    required String iconPackageType,
    required DateTime createdAt,
    required DateTime updatedAt,
    required List<ContentItem> listContent,
  }) = _UpgradeAccountModel;

  factory UpgradeAccountModel.fromJson(Map<String, dynamic> json) =>
      _$UpgradeAccountModelFromJson(json);
}

@freezed
class ContentItem with _$ContentItem {
  const factory ContentItem({
    @JsonKey(name: '_id') required String id,
    required String question,
    required String answer,
    String? faqCategoryId,
    required String accountUpgradeId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ContentItem;

  factory ContentItem.fromJson(Map<String, dynamic> json) =>
      _$ContentItemFromJson(json);
}

extension UpgradeAccountModelExtension on UpgradeAccountModel {
  UpgradeAccountEntity toEntity() {
    return UpgradeAccountEntity(
      id: id,
      title: title,
      currency: curcy,
      isPropose: isPropose,
      type: packageType == 'goiThang'
          ? UpgradePackageType.month
          : UpgradePackageType.year,
      cons: listContent.map((e) => e.answer).toList(),
    );
  }
}
