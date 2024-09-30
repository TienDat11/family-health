import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/data/responses/api_token_response.dart';
import 'package:glasses/domain/repositories/auth_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class LoginUseCase extends UseCaseParams<void, UserCredentials> {
  final AuthRepository repository;
  final StorageRepository localStorage;

  LoginUseCase({
    required this.repository,
    required this.localStorage,
  });

  late UserCredentials credentials;
  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    ApiTokenResponse response = await repository.login(credentials);
    localStorage.setAccessToken(response.accessToken);
    localStorage.setRefreshToken(response.refreshToken);
  }

  @override
  void setParams(UserCredentials params) {
    credentials = params;
  }
}

class RefreshTokenUseCase extends UseCaseParams<void, RefreshTokenCredentials> {
  final AuthRepository repository;
  final StorageRepository localStorage;

  RefreshTokenUseCase({
    required this.repository,
    required this.localStorage,
  });

  late RefreshTokenCredentials credentials;
  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    ApiTokenResponse response = await repository.refresh(credentials);
    localStorage.setAccessToken(response.accessToken);
    localStorage.setRefreshToken(response.refreshToken);
  }

  @override
  void setParams(RefreshTokenCredentials params) {
    credentials = params;
  }
}
