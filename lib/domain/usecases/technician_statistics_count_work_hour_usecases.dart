import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_statistics_count_hour_user_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';

class TechnicianStatisticsParams {
  final String userId;
  final String date;

  TechnicianStatisticsParams({required this.userId, required this.date});
}

class TechnicianStatisticsCountWorkHourUsecases
    extends UseCaseParams<TechnicianStatisticsCountHourUserEntity, TechnicianStatisticsParams> {
  final TechnicianStatisticsRepository repository;
  TechnicianStatisticsParams? _params;

  TechnicianStatisticsCountWorkHourUsecases({required this.repository});

  @override
  Future<TechnicianStatisticsCountHourUserEntity> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    TechnicianStatisticsCountHourUserEntity data =
        await repository.getCountHourUser(_params!.userId, _params!.date);
    return data;
  }

  @override
  void setParams(TechnicianStatisticsParams params) {
    _params = params;
  }
}
