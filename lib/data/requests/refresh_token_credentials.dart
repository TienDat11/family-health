class RefreshTokenCredentials {
  final String accessToken;
  final String refreshToken;

  RefreshTokenCredentials({
    required this.accessToken,
    required this.refreshToken,
  });

  Map<String, dynamic> toJson() {
    return {
      "accessToken": accessToken,
      "refreshToken": refreshToken,
    };
  }
}
