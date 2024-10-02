import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/data/requests/register_credentials.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/data/responses/api_auth_response.dart';
import 'package:glasses/data/responses/api_token_response.dart';
import 'package:glasses/domain/repositories/auth_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class AuthRepositoryImpl extends AuthRepository {
  final ApiClient client;

  AuthRepositoryImpl({required this.client});

  @override
  Future<ApiTokenResponse> login(UserCredentials credentials) async {
    Response response = await client.post(
      ApiEndpoints.login,
      data: credentials.toJson(),
    );
    LogUtils.d("[DATA]:: ${response.data}");
    return ApiTokenResponse.fromJson(response.data);
  }

  @override
  Future<ApiRegisterResponse> register(RegisterCredentials credentials) async {
    Response response = await client.post(
      ApiEndpoints.register,
      data: credentials.toJson(),
    );
    LogUtils.d("[DATA]:: ${response.data}");
    return ApiRegisterResponse.fromJson(response.data);
  }

  @override
  Future<ApiTokenResponse> refresh(RefreshTokenCredentials credentials) async {
    Response response = await client.post(
      ApiEndpoints.refreshToken,
      data: credentials.toJson(),
    );
    LogUtils.d("[DATA]:: ${response.data}");
    return ApiTokenResponse.fromJson(response.data);
  }
}
