import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_work_hour_usecases.dart';

class TechnicianDailyStatisticsResponseUsecases
    extends UseCaseParams<List<TechnicianDailyStatisticsEntity>, TechnicianStatisticsParams> {
  final TechnicianStatisticsRepository repository;
  TechnicianStatisticsParams? _params;

  TechnicianDailyStatisticsResponseUsecases({required this.repository});

  @override
  Future<List<TechnicianDailyStatisticsEntity>> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    List<TechnicianDailyStatisticsEntity> data =
        await repository.getCustomerStatistics(_params!.date);
    return data;
  }

  @override
  void setParams(TechnicianStatisticsParams params) {
    _params = params;
  }
}
