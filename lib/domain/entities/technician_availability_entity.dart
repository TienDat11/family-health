import 'package:glasses/data/responses/check_job_time_response_dto.dart';
import 'package:glasses/domain/enums/availability_status.dart';

class TechnicianAvailabilityEntity {
  final String technicianId;
  final DateTime schedule;
  final String serveTime;
  final AvailabilityStatus status;
  final String message;

  TechnicianAvailabilityEntity({
    required this.technicianId,
    required this.schedule,
    required this.serveTime,
    required this.status,
    required this.message,
  });
}

extension CheckJobTimeMapper on CheckJobTimeResponseDto {
  TechnicianAvailabilityEntity toEntity({
    required String technicianId,
    required DateTime schedule,
    required String serveTime,
  }) {
    final st = (status == 200)
        ? AvailabilityStatus.available
        : AvailabilityStatus.busy;
    return TechnicianAvailabilityEntity(
      technicianId: technicianId,
      schedule: DateTime(schedule.year, schedule.month, schedule.day),
      serveTime: serveTime,
      status: st,
      message: message,
    );
  }
}
