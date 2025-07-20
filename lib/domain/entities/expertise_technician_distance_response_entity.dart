import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';

class ExpertiseTechnicianDistanceResponseEntity {
  final int total;
  final List<ExpertiseTechnicianDistanceEntity> data;
 
  ExpertiseTechnicianDistanceResponseEntity({
    required this.total,
    required this.data,
  });
} 