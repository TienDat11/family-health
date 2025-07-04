import 'package:glasses/data/models/accumulate_commission_statistic_model.dart';
import 'package:glasses/data/models/accumulate_history_model.dart';
import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class AccumulateRepository {
  Future<ApiListResponse<AccumulateModel>> getReferralCode(String userId);
  Future<ApiListResponse<AccumulateHistoryModel>> getHistories({
    required String accumulateId,
    required String roleUserEnterCode,
    DateTime? datetime,
    String? status,
  });
  Future<AccumulateCommissionStatisticModel> getAccumulateCommissionStatistic({
    required String userId,
  });
  Future<void> addReferralCode({
    required String userId,
    required String code,
  });
}
