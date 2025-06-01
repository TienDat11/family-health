import 'package:glasses/data/models/user_model.dart';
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
import 'package:image_picker/image_picker.dart';

abstract class AuthRepository {
  Future<ApiTokenResponse> login(UserCredentials credentials);
  Future<ApiRegisterResponse> register(RegisterCredentials credentials);
  Future<ApiTechnicianRegisterData> technicianRegister(
    TechnicianRegisterCredentials credentials,
  );
  Future<void> uploadTechnicianPhotos(
      String id, TechnicianImageType type, List<XFile> photos);
  Future<ApiForgotPasswordResponse> forgotPass(
    ForgotPasswordCredentials credentials,
  );
  Future<ApiCheckOtpResponse> checkOtp(CheckOtpCredentials credentials);
  Future<ApiResetPasswordResponse> resetPassword(
    ResetPasswordCredentials credentials,
  );
  Future<ApiTokenResponse> refresh(RefreshTokenCredentials credentials);
  Future<dynamic> sendOtp(SendOtpParams params);
  Future<UserQrModel> fetchUserByQR({required String pId});
}
