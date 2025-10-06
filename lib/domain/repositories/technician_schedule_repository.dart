import 'package:glasses/domain/entities/technician_availability_entity.dart';

abstract class TechnicianScheduleRepository {
  Future<TechnicianAvailabilityEntity> checkAvailability({
    required String technicianId,
    required DateTime schedule,
    required String serveTime,
    required String busyMinutes,
  });
}
