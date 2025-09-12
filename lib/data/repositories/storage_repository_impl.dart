import 'dart:ui';

import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';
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

  final String kLocaleKey = 'LOCALE_KEY';

  final String kNumOfJobs = 'NUM_OF_JOBS';

  final String kIsTechnicianOffKey = 'IS_TECHNICIAN_OFF';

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
    clearProfileRole();
    preferences.remove(kIsTechnicianOffKey);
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

  // kProfileRole
  final String kProfileRoleKey = 'PROFILE_ROLE_KEY';

  @override
  void clearProfileRole() {
    preferences.setString(kProfileRoleKey, Constants.kEmpty);
  }

  @override
  UserType getProfileRole() {
    final String? userType = preferences.getString(kProfileRoleKey);
    if (userType.isNullOrEmpty) {
      return UserType.client;
    }
    return UserType.fromValue(userType!);
  }

  @override
  void setProfileRole(UserType type) {
    preferences.setString(kProfileRoleKey, type.value);
  }

  @override
  Locale getLocale() {
    final String? savedLocale = preferences.getString(kLocaleKey);
    if (savedLocale.isNullOrEmpty) {
      return const Locale('vi');
    }
    return Locale(savedLocale!);
  }

  @override
  void setLocale(String locale) {
    preferences.setString(kLocaleKey, locale);
  }

  @override
  void setNumOfJobs(int? numOfJobs) {
    preferences.setInt(kNumOfJobs, numOfJobs ?? 0);
  }

  @override
  int getNumOfJobs() {
    return preferences.getInt(kNumOfJobs) ?? 0;
  }

  @override
  bool getIsTechnicianOff() {
    return preferences.getBool(kIsTechnicianOffKey) ?? false;
  }

  @override
  void setIsTechnicianOff(bool isTechnicianOff) {
    preferences.setBool(kIsTechnicianOffKey, isTechnicianOff);
  }
}
