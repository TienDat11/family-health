class UserCredentials {
  final String username;
  final String password;
  final String deviceId;

  UserCredentials({
    required this.username,
    required this.password,
    required this.deviceId,
  });

  Map<String, dynamic> toJson() {
    return {
      "username": username,
      "password": password,
      "deviceId":
          "dAjGbSRsS_OF2NDLBfvfMd:APA91bE50bOi03Ewx5LexezkrgUNLVdn7ljHip_TvIO9E5s9xEJSn-q_esQ0edPYH94bJJAKCnLc-_nMoFMDi5icC89mRPGr2E-h1OOMhdJusbw1MG4vmw0",
    };
  }
}
