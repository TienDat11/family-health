import 'package:glasses/domain/entities/service_entity.dart';

class LuckyNumberEntity {
  final String packageId;
  final ServiceEntity? service;
  final int luckyNumberCode;
  final String? transactionCode;

  const LuckyNumberEntity({
    required this.packageId,
    required this.luckyNumberCode,
    this.service,
    this.transactionCode,
  });
}
