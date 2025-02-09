import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  factory UserModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'fullName') required String fullName,
    @JsonKey(name: 'role') required String role,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'address') required String? address,
    @JsonKey(name: 'referralCode') required String? referralCode,
    @JsonKey(name: 'createdAt') required String? createdAt,
    @JsonKey(name: 'updatedAt') required String? updatedAt,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'isVerify') required bool isVerify,
    @JsonKey(name: 'lastLogin') required String? lastLogin,
    @JsonKey(name: 'avatar') required String? avatar,
    @JsonKey(name: 'birth') required String? birth,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelExtension on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      fullName: fullName,
      phoneNumber: phone,
      avatar: avatar,
    );
  }
}
