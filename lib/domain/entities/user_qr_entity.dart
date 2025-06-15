class UserQrEntity {
  final String? avatar;
  final String fullName;
  final String role;
  final String email;
  final String referralCode;
  final String gender;
  final String phoneNumber;
  final int uptime;
  final List<String> services;

  UserQrEntity({
    this.avatar,
    required this.role,
    required this.fullName,
    required this.email,
    required this.referralCode,
    required this.gender,
    required this.phoneNumber,
    required this.uptime,
    this.services = const [],
  });
}
