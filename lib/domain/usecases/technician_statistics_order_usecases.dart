import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_hour_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_work_hour_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TechnicianStatisticsOrderUsecases
    extends UseCaseParams<List<TechnicianDailyStatisticsHourEntity>, TechnicianStatisticsParams> {
  final TechnicianStatisticsRepository repository;
  TechnicianStatisticsParams? _params;

  TechnicianStatisticsOrderUsecases({required this.repository});

  @override
  Future<List<TechnicianDailyStatisticsHourEntity>> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    try {
      List<TechnicianDailyStatisticsHourEntity> data =
      await repository.getOrderStatistics(_params!.date);
      return data;
    } catch (e) {
      LogUtils.d('Lỗi ở tầng này  ${e.toString()}');
      rethrow;
    }
  }

  @override
  void setParams(TechnicianStatisticsParams params) {
    _params = params;
  }
}
