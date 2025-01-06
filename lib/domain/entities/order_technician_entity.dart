import 'package:glasses/domain/entities/technician_entity.dart';

class OrderTechnicianEntity {
  final String id;
  final TechnicianEntity? technician;

  OrderTechnicianEntity({
    required this.id,
    this.technician,
  });
}
