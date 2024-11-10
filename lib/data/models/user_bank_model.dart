import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_bank_model.freezed.dart';
part 'user_bank_model.g.dart';

enum UserBankType {
  creditCard("creditCard"),
  bank("bank"),
  wallet("wallet");

  const UserBankType(this.value);
  final String value;
}

@freezed
class UserBankModel with _$UserBankModel {
  const factory UserBankModel({
    @JsonKey(name: '_id') required String id,
    required String numberCard,
    required String ownerName,
    required String phone,
    required String ccvCode,
    required String expireTime,
    required String user,
    required String type,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: '__v') int? version,
  }) = _UserBankModel;

  factory UserBankModel.fromJson(Map<String, dynamic> json) =>
      _$UserBankModelFromJson(json);
}
