import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';

abstract class ProfileRepository {
  Future<UserModel> getProfile();
  String getUserId();
  Future<void> deleteProfile();
  Future<void> changePassword(String userId, ChangePasswordParams params);
    Future<void> changeProfileRepository(
      String userId, ChangeProfileParams params);
}
