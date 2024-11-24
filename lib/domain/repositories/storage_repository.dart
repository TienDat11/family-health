import 'package:glasses/domain/enums/user_type.dart';

abstract class StorageRepository {
  String? getAccessToken();
  String? getRefreshToken();
  String? getProfileId();
  void setProfileId(String profileId);
  void setAccessToken(String accessToken);
  void setRefreshToken(String refreshToken);
  void clearProfileId();
  void clearAccessToken();
  void clearRefreshToken();
  UserType getProfileRole();
  void setProfileRole(UserType type);
  void clearProfileRole();
  void clear();
}
