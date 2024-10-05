abstract class StorageRepository {
  String? getAccessToken();
  String? getRefreshToken();
  void setAccessToken(String accessToken);
  void setRefreshToken(String refreshToken);
  void clear();
}
