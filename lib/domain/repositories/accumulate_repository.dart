import 'package:glasses/data/models/accumulate_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class AccumulateRepository {
  Future<ApiListResponse<AccumulateModel>> getReferralCode(String userId);
  Future<void> addReferralCode({
    required String userId,
    required String code,
  });
}
