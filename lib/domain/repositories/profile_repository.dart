import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_password_params.dart';

abstract class ProfileRepository {
  Future<UserModel> getProfile();
  String getUserId();
  Future<void> deleteProfile({required String id});
  Future<void> changePassword(String userId, ChangePasswordParams params);
}
