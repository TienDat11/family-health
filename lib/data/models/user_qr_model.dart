import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/entities/user_qr_entity.dart';

part 'user_qr_model.freezed.dart';
part 'user_qr_model.g.dart';

@freezed
class UserExpertiseModel with _$UserExpertiseModel {
  factory UserExpertiseModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'date') required DateTime date,
    @JsonKey(name: 'technicianId') required String technicianId,
  }) = _UserExpertiseModel;

  factory UserExpertiseModel.fromJson(Map<String, dynamic> json) =>
      _$UserExpertiseModelFromJson(json);
}

@freezed
class UserQrModel with _$UserQrModel {
  factory UserQrModel({
    @JsonKey(name: 'uptime') required String uptime,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'fullName') required String fullName,
    @JsonKey(name: 'expertise') required UserExpertiseModel? expertise,
    @JsonKey(name: 'referralCode') required String referralCode,
  }) = _UserQrModel;

  factory UserQrModel.fromJson(Map<String, dynamic> json) =>
      _$UserQrModelFromJson(json);
}

extension UserQrModelExtension on UserQrModel {
  UserQrEntity toEntity() {
    return UserQrEntity(
      fullName: fullName,
      phoneNumber: phone,
      gender: gender,
      email: email,
      referralCode: referralCode,
      uptime: uptime,
    );
  }
}
