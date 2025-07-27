import 'package:glasses/data/models/manipulate_upgrade_account_model.dart';
import 'package:glasses/data/models/upgrade_account_model.dart';
import 'package:glasses/data/requests/upgrade_account_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class UpgradeAccountRepository {
  Future<ApiListResponse<UpgradeAccountModel>> getMonthlyPackages();
  Future<ApiListResponse<UpgradeAccountModel>> getYearlyPackages();
  Future<ManipulateUpgradeAccountModel> upgradeAccountPackage(
      {required UpgradeAccountBody params});
}
