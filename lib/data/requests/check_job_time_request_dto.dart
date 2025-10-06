import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_job_time_request_dto.freezed.dart';
part 'check_job_time_request_dto.g.dart';

@freezed
class CheckJobTimeRequestDto with _$CheckJobTimeRequestDto {
  const factory CheckJobTimeRequestDto({
    required String technicianId,
    required String schedule,
    required String serveTime,
    required String busyMinutes,
  }) = _CheckJobTimeRequestDto;

  factory CheckJobTimeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CheckJobTimeRequestDtoFromJson(json);
}
