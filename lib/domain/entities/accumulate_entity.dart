import 'package:glasses/domain/entities/user_entity.dart';

class AccumulateEntity {
  final String id;
  final String referralCode;
  final int currentPoint;
  final int successInvitation;
  final int waitingInvitation;
  final List<AccumulateHistoryEntity> histories;

  AccumulateEntity({
    required this.id,
    required this.referralCode,
    required this.currentPoint,
    required this.successInvitation,
    required this.waitingInvitation,
    this.histories = const [],
  });
}

class AccumulateHistoryEntity {
  final String id;
  final UserEntity? user;
  final bool isRegistration;
  final bool isOrdered;
  final bool isCheckedOut;
  final bool hasUsingVoucher;

  AccumulateHistoryEntity({
    required this.id,
    this.user,
    required this.isRegistration,
    required this.isOrdered,
    required this.isCheckedOut,
    required this.hasUsingVoucher,
  });
}
