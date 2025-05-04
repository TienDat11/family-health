import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';

part 'user_bank_model.freezed.dart';
part 'user_bank_model.g.dart';

@freezed
class UserBankModel with _$UserBankModel {
  const factory UserBankModel({
    @JsonKey(name: '_id') required String id,
    required String? numberCard,
    required String? numberAccount,
    required String? ownerName,
    required String? bankName,
    required String? phone,
    required String? cccdNumber,
    required String? ccvCode,
    required String? expireTime,
    required String? type,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: 'isAccountPaymentDefault') required bool isDefault,
    @JsonKey(name: '__v') int? version,
  }) = _UserBankModel;

  factory UserBankModel.fromJson(Map<String, dynamic> json) =>
      _$UserBankModelFromJson(json);
}

extension UserBankModelExtension on UserBankModel {
  UserBankEntity toEntity() {
    return UserBankEntity(
      id: id,
      name: ownerName ?? '',
      type: UserBankType.values.firstWhere((e) => e.value == type),
      isDefault: isDefault,
      bank: bankName ?? '',
      account: numberAccount ?? '',
    );
  }
}
