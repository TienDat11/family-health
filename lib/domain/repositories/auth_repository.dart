import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/data/responses/api_token_response.dart';

abstract class AuthRepository {
  Future<ApiTokenResponse> login(UserCredentials credentials);
  Future<ApiTokenResponse> refresh(RefreshTokenCredentials credentials);
}
