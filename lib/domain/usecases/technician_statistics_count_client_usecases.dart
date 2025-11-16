import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_statistics_count_client_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_work_hour_usecases.dart';

class TechnicianStatisticsCountClientUsecases
    extends UseCaseParams<TechnicianStatisticsCountClientEntity, TechnicianStatisticsParams> {
  final TechnicianStatisticsRepository repository;
  TechnicianStatisticsParams? _params;

  TechnicianStatisticsCountClientUsecases({required this.repository});

  @override
  Future<TechnicianStatisticsCountClientEntity> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    TechnicianStatisticsCountClientEntity data =
    await repository.getCountClient(_params!.userId, _params!.date);
    return data;
  }

  @override
  void setParams(TechnicianStatisticsParams params) {
    _params = params;
  }
}
