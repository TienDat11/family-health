import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/transaction_manipulate_model.dart';
import 'package:glasses/data/models/transaction_model.dart';
import 'package:glasses/data/requests/cash_transaction_params.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/transaction_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TransactionRepositoryImpl extends TransactionRepository {
  final ApiClient client;
  TransactionRepositoryImpl({required this.client});

  @override
  Future<TransactionManipulateModel> manipulate({
    required TransactionParams params,
  }) async {
    final response = await client.post(
      ApiEndpoints.manipulateTransaction,
      data: params.toJson(),
    );
    return TransactionManipulateModel.fromJson(response.data['result']);
  }

  @override
  Future<ApiListResponse<TransactionModel>> getHistoryTransactions({
    UserTransactionParams? params,
  }) async {
    LogUtils.methodIn(message: "${params?.toJson()}");
    final response = await client.get(
      ApiEndpoints.userTransactions,
      queryParameters: params?.toJson(),
    );
    final results = ApiListResponse.fromJson(
      response.data,
      (json) => TransactionModel.fromJson(json as Map<String, dynamic>),
    );
    LogUtils.d("RESULTS::: $results");
    return results;
  }

  @override
  Future<CashTransactionManipulateModel> createCashTransactions(
      {CashTransactionParams? params}) async {
    LogUtils.methodIn(message: "${params?.toJson().toString()}");
    final response = await client.post(
      ApiEndpoints.cashTransaction,
      data: params?.toJson(),
    );
    return CashTransactionManipulateModel.fromJson(response.data["result"]);
  }
}
