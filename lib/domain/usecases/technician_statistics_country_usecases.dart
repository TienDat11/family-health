import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/statistics_transaction_model.dart';
import 'package:glasses/data/requests/statistic_transaction_params.dart';
import 'package:glasses/domain/entities/statistic_transaction_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_work_hour_usecases.dart';

class TechnicianStatisticsCountryUsecases
    extends UseCaseParams<List<TechnicianStatisticsCountryEntity>, TechnicianStatisticsParams> {
  final TechnicianStatisticsRepository repository;
  TechnicianStatisticsParams? _params;

  TechnicianStatisticsCountryUsecases({required this.repository});

  @override
  Future<List<TechnicianStatisticsCountryEntity>> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }
    List<TechnicianStatisticsCountryEntity> data =
        await repository.getCountryStatistics(_params!.date);
    return data;
  }

  @override
  void setParams(TechnicianStatisticsParams params) {
    _params = params;
  }
}

class TechnicianStatisticsTransactionUseCases extends UseCaseParams<
    StatisticTransactionEntity, StatisticTransactionParams> {
  final TechnicianStatisticsRepository repository;
  StatisticTransactionParams? params;

  TechnicianStatisticsTransactionUseCases({required this.repository});

  @override
  Future<StatisticTransactionEntity> exec() async {
    StatisticsTransactionModel model =
        await repository.getStatisticTransactions(
      params: params,
    );
    return model.toEntity();
  }

  @override
  void setParams(StatisticTransactionParams params) {
    this.params = params;
  }
}
