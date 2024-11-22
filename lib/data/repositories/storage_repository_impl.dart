import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageRepositoryImpl extends StorageRepository {
  final SharedPreferences preferences;

  StorageRepositoryImpl({
    required this.preferences,
  });

  // access_token
  final String kAccessTokenKey = 'ACCESS_TOKEN_KEY';
  // refresh_token
  final String kRefreshTokenKey = 'REFRESH_TOKEN_KEY';
  // profile_id
  final String kProfileIdKey = 'PROFILE_ID_KEY';

  @override
  String? getAccessToken() {
    return preferences.getString(kAccessTokenKey);
  }

  @override
  void setAccessToken(String accessToken) {
    preferences.setString(kAccessTokenKey, accessToken);
  }

  @override
  String? getRefreshToken() {
    return preferences.getString(kRefreshTokenKey);
  }

  @override
  void setRefreshToken(String refreshToken) {
    preferences.setString(kRefreshTokenKey, refreshToken);
  }

  @override
  void clear() {
    clearAccessToken();
    clearProfileId();
    clearRefreshToken();
  }

  @override
  String? getProfileId() {
    return preferences.getString(kProfileIdKey);
  }

  @override
  void setProfileId(String profileId) {
    preferences.setString(kProfileIdKey, profileId);
  }

  @override
  void clearAccessToken() {
    preferences.setString(kAccessTokenKey, Constants.kEmpty);
  }

  @override
  void clearProfileId() {
    preferences.setString(kProfileIdKey, Constants.kEmpty);
  }

  @override
  void clearRefreshToken() {
    preferences.setString(kRefreshTokenKey, Constants.kEmpty);
  }
}
