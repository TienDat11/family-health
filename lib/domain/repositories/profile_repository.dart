import 'package:glasses/data/models/user_model.dart';

abstract class ProfileRepository {
  Future<UserModel> getProfile();
}
