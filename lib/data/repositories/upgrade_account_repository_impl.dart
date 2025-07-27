import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/manipulate_upgrade_account_model.dart';
import 'package:glasses/data/models/upgrade_account_model.dart';
import 'package:glasses/data/requests/upgrade_account_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/upgrade_account_repository.dart';

class UpgradeAccountRepositoryImpl extends UpgradeAccountRepository {
  final ApiClient client;
  UpgradeAccountRepositoryImpl({required this.client});

  @override
  Future<ApiListResponse<UpgradeAccountModel>> getMonthlyPackages() async {
    final response = await client.get(
      ApiEndpoints.upgradeAccount,
      queryParameters: {'packageType': 'goiThang'},
    );
    return ApiListResponse.fromJson(
      response.data,
      (json) => UpgradeAccountModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<ApiListResponse<UpgradeAccountModel>> getYearlyPackages() async {
    final response = await client.get(
      ApiEndpoints.upgradeAccount,
      queryParameters: {'packageType': 'goiNam'},
    );
    return ApiListResponse.fromJson(
      response.data,
      (json) => UpgradeAccountModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<ManipulateUpgradeAccountModel> upgradeAccountPackage({
    required UpgradeAccountBody params,
  }) async {
    final response = await client.post(
      ApiEndpoints.upgradeAccountPayment,
      data: params.toJson(),
    );
    return ManipulateUpgradeAccountModel.fromJson(
        response.data as Map<String, dynamic>);
  }
}
