import 'package:glasses/domain/entities/user_entity.dart';

class AccumulateEntity {
  final String id;
  final String referralCode;
  final int currentPoint;
  final int amount;
  final int successInvitation;
  final int waitingInvitation;
  final List<AccumulateHistoryEntity> histories;

  AccumulateEntity({
    required this.id,
    required this.referralCode,
    required this.amount,
    required this.currentPoint,
    required this.successInvitation,
    required this.waitingInvitation,
    this.histories = const [],
  });
}

class AccumulateOrderServiceEntity {
  final String id;
  final String name;
  final String? image;

  AccumulateOrderServiceEntity({
    required this.id,
    required this.name,
    this.image,
  });
}

class AccumulateOrderEntity {
  final String id;
  final String code;

  AccumulateOrderEntity({
    required this.id,
    required this.code,
  });
}

class AccumulateExpertiseServiceEntity {
  final String id;
  final String name;

  AccumulateExpertiseServiceEntity({
    required this.id,
    required this.name,
  });
}

class AccumulateHistoryEntity {
  final String id;
  final UserEntity? userIntroduceCode;
  final UserEntity? userEnterCode;
  final AccumulateOrderServiceEntity? orderService;
  final AccumulateOrderEntity? order;
  final AccumulateExpertiseServiceEntity? expertise;
  final bool isRegistration;
  final bool isOrdered;
  final bool isCheckedOut;
  final bool hasUsingVoucher;
  final String status;
  final int serviceAmount;
  final int commissionAmount;
  final DateTime createdAt;

  AccumulateHistoryEntity({
    required this.id,
    this.userIntroduceCode,
    this.userEnterCode,
    this.orderService,
    this.order,
    this.expertise,
    required this.status,
    required this.isRegistration,
    required this.isOrdered,
    required this.isCheckedOut,
    required this.hasUsingVoucher,
    required this.serviceAmount,
    required this.commissionAmount,
    required this.createdAt,
  });
}
