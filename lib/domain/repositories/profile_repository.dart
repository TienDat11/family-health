import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';
import 'package:image_picker/image_picker.dart';

abstract class ProfileRepository {
  Future<UserModel> getProfile();
  String getUserId();
  Future<void> deleteProfile();
  Future<void> changePassword(String userId, ChangePasswordParams params);
  Future<UserModel> changeProfileRepository(
      String userId, ChangeProfileParams params);
  Future<void> changeAvatar(String userId, XFile file);
  Future<QRCodeModel> qrGenerator();
  Future<void> qrDownload();
}
