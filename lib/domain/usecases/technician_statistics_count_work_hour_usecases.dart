import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_statistics_count_hour_user_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';

class TechnicianStatisticsCountWorkHourUsecases
    extends UseCaseParams<TechnicianStatisticsCountHourUserEntity, String> {
  final TechnicianStatisticsRepository repository;
  String? _params;

  TechnicianStatisticsCountWorkHourUsecases({required this.repository});

  @override
  Future<TechnicianStatisticsCountHourUserEntity> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    TechnicianStatisticsCountHourUserEntity data =
        await repository.getCountHourUser(_params!);
    return data;
  }

  @override
  void setParams(String params) {
    _params = params;
  }
}
