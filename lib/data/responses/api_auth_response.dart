import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_auth_response.freezed.dart';
part 'api_auth_response.g.dart';

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiRegisterResponse with _$ApiRegisterResponse {
  factory ApiRegisterResponse({
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'data') required ApiRegisterData data,
  }) = _ApiRegisterResponse;

  factory ApiRegisterResponse.fromJson(Map<String, dynamic> json) {
    return _$ApiRegisterResponseFromJson(json);
  }
}

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiRegisterData with _$ApiRegisterData {
  factory ApiRegisterData({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'role') required String role,
  }) = _ApiRegisterData;

  factory ApiRegisterData.fromJson(Map<String, dynamic> json) {
    return _$ApiRegisterDataFromJson(json);
  }
}

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiTechnicianRegisterData with _$ApiTechnicianRegisterData {
  factory ApiTechnicianRegisterData({
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'data') ApiRegisterData? data,
  }) = _ApiTechnicianRegisterData;

  factory ApiTechnicianRegisterData.fromJson(Map<String, dynamic> json) {
    return _$ApiTechnicianRegisterDataFromJson(json);
  }
}

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiForgotPasswordResponse with _$ApiForgotPasswordResponse {
  factory ApiForgotPasswordResponse({
    @JsonKey(name: 'message') required String message,
    @JsonKey(name: 'data') required ApiForgotPasswordData data,
  }) = _ApiForgotPasswordResponse;

  factory ApiForgotPasswordResponse.fromJson(Map<String, dynamic> json) {
    return _$ApiForgotPasswordResponseFromJson(json);
  }
}

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiForgotPasswordData with _$ApiForgotPasswordData {
  factory ApiForgotPasswordData({
    @JsonKey(name: 'message') required String message,
  }) = _ApiForgotPasswordData;

  factory ApiForgotPasswordData.fromJson(Map<String, dynamic> json) {
    return _$ApiForgotPasswordDataFromJson(json);
  }
}

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiCheckOtpResponse with _$ApiCheckOtpResponse {
  factory ApiCheckOtpResponse({
    @JsonKey(name: 'message') required String message,
  }) = _ApiCheckOtpResponse;

  factory ApiCheckOtpResponse.fromJson(Map<String, dynamic> json) {
    return _$ApiCheckOtpResponseFromJson(json);
  }
}

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiResetPasswordResponse with _$ApiResetPasswordResponse {
  factory ApiResetPasswordResponse({
    @JsonKey(name: 'message') required String message,
  }) = _ApiResetPasswordResponse;

  factory ApiResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return _$ApiResetPasswordResponseFromJson(json);
  }
}
