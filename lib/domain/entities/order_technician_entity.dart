import 'package:glasses/domain/entities/technician_entity.dart';

class OrderTechnicianEntity {
  final String id;
  final String? estimateTime;
  final TechnicianEntity? technician;

  OrderTechnicianEntity({
    required this.id,
    this.estimateTime,
    this.technician,
  });
}

class JourneyOrderEntity {
  final String id;
  final String status;
  final DateTime? date;

  const JourneyOrderEntity({
    required this.id,
    required this.status,
    this.date,
  });
}
