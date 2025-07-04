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
      "deviceId": deviceId,
    };
  }
}
