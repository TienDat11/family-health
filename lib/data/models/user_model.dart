import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/domain/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserImageModel with _$UserImageModel {
  factory UserImageModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'url') required String? url,
    @JsonKey(name: 'mimetype') String? mimetype,
    @JsonKey(name: 'size') int? size,
    @JsonKey(name: 'createdAt') String? createdAt,
  }) = _UserImageModel;

  factory UserImageModel.fromJson(Map<String, dynamic> json) =>
      _$UserImageModelFromJson(json);
}

@freezed
class UserModel with _$UserModel {
  factory UserModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'fullName') required String? fullName,
    @JsonKey(name: 'code') required String? code,
    @JsonKey(name: 'serviceNumber') required int? serviceNumber,
    @JsonKey(name: 'role') required String? role,
    @JsonKey(name: 'email') required String? email,
    @JsonKey(name: 'phone') required String? phone,
    @JsonKey(name: 'address') required String? address,
    @JsonKey(name: 'referralCode') required String? referralCode,
    @JsonKey(name: 'createdAt') required DateTime? createdAt,
    @JsonKey(name: 'updatedAt') required DateTime? updatedAt,
    @JsonKey(name: 'gender') required String? gender,
    @JsonKey(name: 'username') required String? username,
    @JsonKey(name: 'isVerify') required bool? isVerify,
    @JsonKey(name: 'lastLogin') required String? lastLogin,
    @JsonKey(name: 'avatar') required String? avatar,
    @JsonKey(name: 'birth') required String? birth,
    @JsonKey(name: 'nationality') required String? nationality,
    @JsonKey(name: 'accumulateId') required AccumulateModelOrId? accumulate,
    @ExpertiseTechnicianModelOrIdConverter()
    @JsonKey(name: 'expertiseId')
    required ModelOrId<ExpertiseTechnicianModel>? expertise,
    @JsonKey(name: 'walletId') required FHWalletModelOrId? wallet,
    @JsonKey(name: 'listTechnicianImage')
    required List<UserImageModel>? technicianImages,
    @JsonKey(name: "isTechnicianOff") @Default(false) bool isTechnicianOff,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

extension UserModelExtension on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      code: code,
      serviceNumber: serviceNumber,
      fullName: fullName ?? '',
      phoneNumber: phone ?? '',
      avatar: avatar,
      createdAt: createdAt ?? DateTime.now(),
      countryCode: nationality,
      gender: gender,
      address: address,
      wallet: wallet?.model?.toEntity(),
    );
  }
}

@freezed
class QRCodeModel with _$QRCodeModel {
  factory QRCodeModel({
    @JsonKey(name: 'success') required bool success,
    @JsonKey(name: 'data') required String data,
  }) = _QRCodeModel;

  factory QRCodeModel.fromJson(Map<String, dynamic> json) =>
      _$QRCodeModelFromJson(json);
}

extension QRCodeModelExtension on QRCodeModel {
  String _getImageUrl(String image) {
    return '${RemoteConfig().kBaseURL}/$image';
  }

  QRCodeEntity toEntity() {
    return QRCodeEntity(
      path: _getImageUrl(data),
    );
  }
}
