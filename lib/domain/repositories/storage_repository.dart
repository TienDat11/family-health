import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/user_type.dart';

abstract class StorageRepository {
  String? getAccessToken();
  String? getRefreshToken();
  String? getProfileId();
  int getNumOfJobs();
  bool getIsTechnicianOff();
  void setProfileId(String profileId);
  void setNumOfJobs(int? numOfJobs);
  void setAccessToken(String accessToken);
  void setRefreshToken(String refreshToken);
  void setIsTechnicianOff(bool isTechnicianOff);
  void clearProfileId();
  void clearAccessToken();
  void clearRefreshToken();
  UserType getProfileRole();
  void setProfileRole(UserType type);
  void clearProfileRole();
  void clear();
  void setLocale(String locale);
  Locale getLocale();
}
