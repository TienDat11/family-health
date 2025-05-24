import 'package:glasses/domain/entities/fh_wallet_entity.dart';

class UserEntity {
  final String id;
  final String? code;
  final int? serviceNumber;
  final String fullName;
  final String phoneNumber;
  final String? avatar;
  final DateTime createdAt;
  final String? countryCode;
  final String? address;
  final String? gender;
  final FhWalletEntity? wallet;

  UserEntity({
    required this.id,
    this.code,
    this.serviceNumber,
    required this.fullName,
    required this.phoneNumber,
    required this.avatar,
    required this.createdAt,
    this.countryCode,
    this.gender,
    this.address,
    this.wallet,
  });
}

class QRCodeEntity {
  final String? path;

  QRCodeEntity({
    this.path,
  });
}
