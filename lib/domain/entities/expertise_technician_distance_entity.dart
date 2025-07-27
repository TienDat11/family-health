import 'package:glasses/domain/entities/technician_entity.dart';

class ExpertiseTechnicianDistanceEntity {
  final String id;
  final TechnicianEntity technician;
  final DateTime updatedAt;
  final DateTime createdAt;
  final String unit;
  final double distance;

  ExpertiseTechnicianDistanceEntity({
    required this.id,
    required this.technician,
    required this.updatedAt,
    required this.createdAt,
    required this.unit,
    required this.distance,
  });
} 