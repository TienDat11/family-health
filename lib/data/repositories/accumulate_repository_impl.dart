import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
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
}
