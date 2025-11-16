import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/statistics_transaction_model.dart';
import 'package:glasses/data/models/technician_daily_statistics_hour_model.dart';
import 'package:glasses/data/models/technician_daily_statistics_model.dart';
import 'package:glasses/data/models/technician_daily_statistics_response_model.dart';
import 'package:glasses/data/models/technician_statistics_count_client_model.dart';
import 'package:glasses/data/models/technician_statistics_count_hour_user_model.dart';
import 'package:glasses/data/models/technician_statistics_country_model.dart';
import 'package:glasses/data/requests/statistic_transaction_params.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_entity.dart';
import 'package:glasses/domain/entities/technician_daily_statistics_hour_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_count_client_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_count_hour_user_entity.dart';
import 'package:glasses/domain/entities/technician_statistics_country_entity.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TechnicianStatisticsRepositoryImpl
    extends TechnicianStatisticsRepository {
  final ApiClient client;

  TechnicianStatisticsRepositoryImpl({required this.client});

  @override
  Future<List<TechnicianDailyStatisticsEntity>> getCustomerStatistics(String date) async {
    final response = await client.get('${ApiEndpoints.technicianStatisticsGender}?date=$date');
    final statisticsResponse =
        TechnicianDailyStatisticsResponseModel.fromJson(response.data);
    return statisticsResponse.data.map((model) => model.toEntity()).toList();
  }

  @override
  Future<TechnicianStatisticsCountHourUserEntity> getCountHourUser(
      String userId, String date) async {
    final response = await client.get(
        '${ApiEndpoints.technicianStatisticsCountWorkHour}?userId=$userId&date=$date');
    final statisticsResponse =
        TechnicianStatisticsCountHourUserModel.fromJson(response.data);
    return statisticsResponse.toEntity();
  }

  @override
  Future<TechnicianStatisticsCountClientEntity> getCountClient(String userId, String date) async {
    final response = await client.get(
        '${ApiEndpoints.technicianStatisticsCountClient}?userId=$userId&date=$date');
    final statisticsResponse =
        TechnicianStatisticsCountClientModel.fromJson(response.data);
    return statisticsResponse.toEntity();
  }

  @override
  Future<List<TechnicianDailyStatisticsHourEntity>> getOrderStatistics(
      String? date) async {
    final response = await client
        .get('${ApiEndpoints.technicianStatisticsWorkHour}?date=$date');
    final statisticsResponse =
        TechnicianDailyStatisticsHourResponseModel.fromJson(response.data);
    LogUtils.d('Call API thành công ${response.data}');
    return statisticsResponse.data.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<TechnicianStatisticsCountryEntity>> getCountryStatistics(
      String? date) async {
    try {
      final response = await client
          .get('${ApiEndpoints.technicianStatisticsCountry}?date=$date');
      final statisticsResponse =
          TechnicianStatisticsCountryModelResponseModel.fromJson(response.data);
      LogUtils.d('Call API thành công ${response.data}');
      return statisticsResponse.data.map((model) => model.toEntity()).toList();
    } catch (e) {
      LogUtils.d('Sai o getCountryStatistics ${e.toString()}');
      throw e;
    }
  }

  @override
  Future<StatisticsTransactionModel> getStatisticTransactions({
    StatisticTransactionParams? params,
  }) async {
    final response = await client.get(
      ApiEndpoints.technicianStatisticsTransaction,
      queryParameters: params?.toJson(),
    );
    return StatisticsTransactionModel.fromJson(response.data["data"]);
  }
}
