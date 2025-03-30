import 'package:glasses/domain/entities/technician_entity.dart';

class ExpertiseTechnicianEntity {
  final String id;
  final TechnicianEntity technician;
  final DateTime updatedAt;
  final DateTime createdAt;

  ExpertiseTechnicianEntity({
    required this.id,
    required this.technician,
    required this.updatedAt,
    required this.createdAt,
  });
}
