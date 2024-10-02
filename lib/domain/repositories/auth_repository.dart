import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/data/requests/register_credentials.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/data/responses/api_auth_response.dart';
import 'package:glasses/data/responses/api_token_response.dart';

abstract class AuthRepository {
  Future<ApiTokenResponse> login(UserCredentials credentials);
  Future<ApiRegisterResponse> register(RegisterCredentials credentials);
  Future<ApiTokenResponse> refresh(RefreshTokenCredentials credentials);
}
