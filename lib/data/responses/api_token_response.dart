import 'package:freezed_annotation/freezed_annotation.dart';

part 'api_token_response.freezed.dart';
part 'api_token_response.g.dart';

@freezed
@JsonSerializable(genericArgumentFactories: true)
class ApiTokenResponse with _$ApiTokenResponse {
  factory ApiTokenResponse({
    @JsonKey(name: 'refreshToken') required String refreshToken,
    @JsonKey(name: 'accessToken') required String accessToken,
  }) = _ApiTokenResponse;

  factory ApiTokenResponse.fromJson(Map<String, dynamic> json) {
    return _$ApiTokenResponseFromJson(json);
  }
}
