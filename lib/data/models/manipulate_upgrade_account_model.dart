import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/manipulate_upgrade_account_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';

part 'manipulate_upgrade_account_model.freezed.dart';
part 'manipulate_upgrade_account_model.g.dart';

@freezed
class ManipulateUpgradeAccountModel with _$ManipulateUpgradeAccountModel {
  const factory ManipulateUpgradeAccountModel({
    @JsonKey(name: '_id') required String id,
    required String userId,
    required String accountUpgradeId,
    required DateTime startDate,
    required DateTime endDate,
  }) = _ManipulateUpgradeAccountModel;

  factory ManipulateUpgradeAccountModel.fromJson(Map<String, dynamic> json) =>
      _$ManipulateUpgradeAccountModelFromJson(json);
}

extension ManipulateUpgradeAccountModelExtension
    on ManipulateUpgradeAccountModel {
  ManipulateUpgradeAccountEntity toEntity() {
    return ManipulateUpgradeAccountEntity(
      id: id,
      startDate: startDate,
      endDate: endDate,
    );
  }
}
