import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/user_qr_model.dart';
import 'package:glasses/data/requests/check_otp_credentials.dart';
import 'package:glasses/data/requests/forgot_password_credentials.dart';
import 'package:glasses/data/requests/refresh_token_credentials.dart';
import 'package:glasses/data/requests/register_credentials.dart';
import 'package:glasses/data/requests/reset_password_credentials.dart';
import 'package:glasses/data/requests/send_otp_params.dart';
import 'package:glasses/data/requests/technician_register_credentials.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/data/responses/api_auth_response.dart';
import 'package:glasses/data/responses/api_token_response.dart';
import 'package:glasses/domain/entities/user_qr_entity.dart';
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
    LogUtils.d(
        "Tôi xem các tham số truyền vào thử deviceId: ${params.deviceId}, username: ${params.username}, password: ${params.password} ");
    credentials = params;
  }
}

class RegisterUseCase extends UseCaseParams<void, RegisterCredentials> {
  final AuthRepository repository;

  RegisterUseCase({
    required this.repository,
  });

  late RegisterCredentials credentials;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    await repository.register(credentials);
  }

  @override
  void setParams(RegisterCredentials params) {
    credentials = params;
  }
}

class UploadTechnicianPhotosUseCase
    extends UseCaseParams<void, UploadPhotosParams> {
  final AuthRepository repository;

  UploadTechnicianPhotosUseCase({
    required this.repository,
  });

  late UploadPhotosParams params;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    await repository.uploadTechnicianPhotos(
      params.id,
      params.type,
      params.files,
    );
  }

  @override
  void setParams(UploadPhotosParams params) {
    this.params = params;
  }
}

class RegisterTechnicianUseCase extends UseCaseParams<ApiTechnicianRegisterData,
    TechnicianRegisterCredentials> {
  final AuthRepository repository;

  RegisterTechnicianUseCase({
    required this.repository,
  });

  late TechnicianRegisterCredentials credentials;

  @override
  Future<ApiTechnicianRegisterData> exec() async {
    LogUtils.methodIn();
    ApiTechnicianRegisterData response =
        await repository.technicianRegister(credentials);
    return response;
  }

  @override
  void setParams(TechnicianRegisterCredentials params) {
    credentials = params;
  }
}

class ForgotPassUseCase extends UseCaseParams<void, ForgotPasswordCredentials> {
  final AuthRepository repository;

  ForgotPassUseCase({
    required this.repository,
  });

  late ForgotPasswordCredentials credentials;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    ApiForgotPasswordResponse response =
        await repository.forgotPass(credentials);
    LogUtils.methodOut(message: "ForgotPassUseCase:: ${response.toString()}");
  }

  @override
  void setParams(ForgotPasswordCredentials params) {
    credentials = params;
  }
}

class ResendOtpUseCase extends UseCaseParams<void, SendOtpParams> {
  final AuthRepository repository;

  ResendOtpUseCase({
    required this.repository,
  });

  late SendOtpParams credentials;

  @override
  Future<void> exec() async {
    await repository.sendOtp(credentials);
  }

  @override
  void setParams(SendOtpParams params) {
    credentials = params;
  }
}

class CheckOtpUseCase extends UseCaseParams<void, CheckOtpCredentials> {
  final AuthRepository repository;

  CheckOtpUseCase({
    required this.repository,
  });

  late CheckOtpCredentials credentials;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    ApiCheckOtpResponse response = await repository.checkOtp(credentials);
    LogUtils.methodOut(message: "CheckOtpUseCase:: ${response.toString()}");
  }

  @override
  void setParams(CheckOtpCredentials params) {
    credentials = params;
  }
}

class ResetPasswordUsecase
    extends UseCaseParams<void, ResetPasswordCredentials> {
  final AuthRepository repository;

  ResetPasswordUsecase({
    required this.repository,
  });

  late ResetPasswordCredentials credentials;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    ApiResetPasswordResponse response =
        await repository.resetPassword(credentials);
    LogUtils.methodOut(
      message: "ResetPasswordUsecase:: ${response.toString()}",
    );
  }

  @override
  void setParams(ResetPasswordCredentials params) {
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

class GetUserProfileByQRCodeUseCase
    extends UseCaseParams<UserQrEntity, String> {
  final AuthRepository repository;

  GetUserProfileByQRCodeUseCase({
    required this.repository,
  });

  late String params;
  @override
  Future<UserQrEntity> exec() async {
    LogUtils.methodIn();
    UserQrModel response = await repository.fetchUserByQR(pId: params);
    return response.toEntity();
  }

  @override
  void setParams(String params) {
    this.params = params;
  }
}

class ClearDeviceIdUseCase extends UseCase<void> {
  final AuthRepository repository;

  ClearDeviceIdUseCase({
    required this.repository,
  });
  @override
  Future<void> exec() async {
    await repository.clearDeviceId();
  }
}
