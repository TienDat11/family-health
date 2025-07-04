import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/accumulate_commission_statistic_model.dart';
import 'package:glasses/data/models/accumulate_history_model.dart';
import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/accumulate_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class AccumulateRepositoryImpl extends AccumulateRepository {
  final ApiClient client;

  AccumulateRepositoryImpl({required this.client});

  @override
  Future<ApiListResponse<AccumulateModel>> getReferralCode(
      String userId) async {
    final response =
        await client.get("${ApiEndpoints.accumulate}?userId=$userId");
    return ApiListResponse.fromJson(
      response.data,
      (json) => AccumulateModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<void> addReferralCode({
    required String userId,
    required String code,
  }) {
    return client.post(
      ApiEndpoints.addAccumulate,
      data: {
        "referralCode": code,
        "userId": userId,
      },
    );
  }

  @override
  Future<AccumulateCommissionStatisticModel> getAccumulateCommissionStatistic({
    required String userId,
  }) async {
    final response = await client.get(ApiEndpoints.statisticAccumulate(userId));
    return AccumulateCommissionStatisticModel.fromJson(
      response.data['data'] as Map<String, dynamic>,
    );
  }

  @override
  Future<ApiListResponse<AccumulateHistoryModel>> getHistories({
    required String accumulateId,
    required String roleUserEnterCode,
    DateTime? datetime,
    String? status,
  }) async {
    String url = "${ApiEndpoints.historyAccumulate}?accumulateId=$accumulateId";
    url += "&roleUserEnterCode=$roleUserEnterCode";
    url += "&roleUserShareCode=technician";
    if (datetime != null) {
      url += "&date=$datetime";
    }
    if (status != null) {
      url += "&status=$status";
    }
    final response = await client.get(url);
    return ApiListResponse.fromJson(
      response.data,
      (json) => AccumulateHistoryModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
