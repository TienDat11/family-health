import 'dart:convert';
import 'package:glasses/data/requests/check_job_time_request_dto.dart';
import 'package:glasses/data/responses/check_job_time_response_dto.dart';
import 'package:glasses/domain/enums/availability_status.dart';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/domain/entities/technician_availability_entity.dart';
import 'package:glasses/domain/repositories/technician_schedule_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';

class TechnicianScheduleRepositoryImpl implements TechnicianScheduleRepository {
  final ApiClient api;

  TechnicianScheduleRepositoryImpl({required this.api});

  @override
  Future<TechnicianAvailabilityEntity> checkAvailability({
    required String technicianId,
    required DateTime schedule,
    required String serveTime,
    required String busyMinutes,
  }) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(schedule);
    final req = CheckJobTimeRequestDto(
      technicianId: technicianId,
      schedule: dateStr,
      serveTime: serveTime,
      busyMinutes: busyMinutes
    );

    LogUtils.d(
        '[Repo.checkAvailability] POST ${ApiEndpoints.ordersCheckTimeKTV} body=${req.toJson()}');

    try {
      final Response resp = await api.post(
        ApiEndpoints.ordersCheckTimeKTV,
        data: req.toJson(),
      );

      final dynamic raw = resp.data;
      final Map<String, dynamic> json = raw is Map<String, dynamic>
          ? raw
          : Map<String, dynamic>.from(jsonDecode(raw.toString()));

      final dto = CheckJobTimeResponseDto.fromJson(json);
      return dto.toEntity(
        technicianId: technicianId,
        schedule: schedule,
        serveTime: serveTime,
      );
    } catch (e) {
      LogUtils.e('[Repo.checkAvailability] error: $e');
      return TechnicianAvailabilityEntity(
        technicianId: technicianId,
        schedule: schedule,
        serveTime: serveTime,
        status: AvailabilityStatus.busy,
        message: 'Không thể kiểm tra lịch KTV.',
      );
    }
  }
}
