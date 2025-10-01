import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_job_time_response_dto.freezed.dart';
part 'check_job_time_response_dto.g.dart';

@freezed
class CheckJobTimeResponseDto with _$CheckJobTimeResponseDto {
  const factory CheckJobTimeResponseDto({
    required int status,
    required String message,
  }) = _CheckJobTimeResponseDto;

  factory CheckJobTimeResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CheckJobTimeResponseDtoFromJson(json);
}