import 'package:glasses/data/models/statistics_transaction_model.dart';
import 'package:glasses/data/requests/statistic_transaction_params.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_entity.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_hour_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_count_client_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_count_hour_user_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';

abstract class TechnicianStatisticsRepository {
  Future<List<TechnicianDailyStatisticsEntity>> getCustomerStatistics();
  Future<TechnicianStatisticsCountHourUserEntity> getCountHourUser(
      String userId);
  Future<TechnicianStatisticsCountClientEntity> getCountClient(String userId);
  Future<List<TechnicianDailyStatisticsHourEntity>> getOrderStatistics(
      String? date);
  Future<List<TechnicianStatisticsCountryEntity>> getCountryStatistics(
      String? date);
  Future<StatisticsTransactionModel> getStatisticTransactions({
    StatisticTransactionParams? params,
  });
}
