class UserCredentials {
  final String username;
  final String password;
  final String deviceId;
  final double latitude;
  final double longitude;

  UserCredentials({
    required this.username,
    required this.password,
    required this.deviceId,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      "username": username,
      "password": password,
      "deviceId": deviceId,
      "latitude": latitude,
      "longitude": longitude,
    };
  }
}
