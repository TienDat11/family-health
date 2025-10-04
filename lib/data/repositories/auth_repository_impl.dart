import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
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
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/auth_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:image_picker/image_picker.dart';

class AuthRepositoryImpl extends AuthRepository {
  final ApiClient client;

  AuthRepositoryImpl({required this.client});

  @override
  Future<ApiTokenResponse> login(UserCredentials credentials) async {
    Response response = await client.post(
      ApiEndpoints.login,
      data: credentials.toJson(),
    );
    return ApiTokenResponse.fromJson(response.data);
  }

  @override
  Future<ApiRegisterResponse> register(RegisterCredentials credentials) async {
    Response response = await client.post(
      ApiEndpoints.register,
      data: credentials.toJson(),
    );
    return ApiRegisterResponse.fromJson(response.data);
  }

  @override
  Future<ApiTechnicianRegisterData> technicianRegister(
    TechnicianRegisterCredentials credentials,
  ) async {
    LogUtils.d("msg: ${credentials.toJson()}");
    Response response = await client.post(
      ApiEndpoints.technicianRegister,
      data: credentials.toJson(),
    );
    return ApiTechnicianRegisterData.fromJson(response.data);
  }

  @override
  Future<ApiTokenResponse> refresh(RefreshTokenCredentials credentials) async {
    LogUtils.d("msg: ${credentials.toJson()}");
    Response response = await client.post(
      ApiEndpoints.refreshToken,
      data: credentials.toJson(),
    );
    return ApiTokenResponse.fromJson(response.data);
  }

  @override
  Future<ApiForgotPasswordResponse> forgotPass(
    ForgotPasswordCredentials credentials,
  ) async {
    Response response = await client.post(
      ApiEndpoints.forgotPassword,
      data: credentials.toJson(),
    );
    return ApiForgotPasswordResponse.fromJson(response.data);
  }

  @override
  Future<ApiCheckOtpResponse> checkOtp(CheckOtpCredentials credentials) async {
    LogUtils.d("msg: ${credentials.toJson()}");
    Response response = await client.post(
      ApiEndpoints.checkOtp,
      data: credentials.toJson(),
    );
    return ApiCheckOtpResponse.fromJson(response.data);
  }

  @override
  Future<ApiResetPasswordResponse> resetPassword(
    ResetPasswordCredentials credentials,
  ) async {
    Response response = await client.post(
      ApiEndpoints.updatePassword,
      data: credentials.toJson(),
    );
    return ApiResetPasswordResponse.fromJson(response.data);
  }

  @override
  Future<dynamic> sendOtp(SendOtpParams params) async {
    Response response = await client.post(
      ApiEndpoints.sendOtp,
      data: params.toJson(),
    );
    return response;
  }

  @override
  Future<void> uploadTechnicianPhotos(
      String id, TechnicianImageType type, List<XFile> photos) {
    return client.uploadImages(
      ApiEndpoints.addTechnicianPhotos(id),
      type: type,
      filePaths: photos.map((e) => e.path).toList(),
    );
  }

  @override
  Future<UserQrModel> fetchUserByQR({required String pId}) async {
    final response = await client.get(
      ApiEndpoints.fetchUserByQRCode(pId),
    );
    return UserQrModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> clearDeviceId() async {
    await client.post(ApiEndpoints.clearDeviceId);
  }
}
