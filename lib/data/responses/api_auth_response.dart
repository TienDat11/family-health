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
