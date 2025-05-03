class UserEntity {
  final String id;
  final String? code;
  final int? serviceNumber;
  final String fullName;
  final String phoneNumber;
  final String? avatar;
  final DateTime createdAt;
  final String? countryCode;

  UserEntity({
    required this.id,
    this.code,
    this.serviceNumber,
    required this.fullName,
    required this.phoneNumber,
    required this.avatar,
    required this.createdAt,
    this.countryCode,
  });
}

class QRCodeEntity {
  final String? path;

  QRCodeEntity({
    this.path,
  });
}
