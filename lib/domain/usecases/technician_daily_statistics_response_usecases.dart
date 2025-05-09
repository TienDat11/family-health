import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';

class TechnicianDailyStatisticsResponseUsecases
    extends UseCase<List<TechnicianDailyStatisticsEntity>> {
  final TechnicianStatisticsRepository repository;

  TechnicianDailyStatisticsResponseUsecases({required this.repository});

  @override
  Future<List<TechnicianDailyStatisticsEntity>> exec() async {
    List<TechnicianDailyStatisticsEntity> data =
        await repository.getCustomerStatistics();
    return data;
  }
}
