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
  void clear();
}
