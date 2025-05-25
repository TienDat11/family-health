import 'package:glasses/data/models/transaction_manipulate_model.dart';
import 'package:glasses/data/models/transaction_model.dart';
import 'package:glasses/data/requests/cash_transaction_params.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class TransactionRepository {
  Future<TransactionManipulateModel> manipulate({
    required TransactionParams params,
  });

  Future<ApiListResponse<TransactionModel>> getHistoryTransactions({
    UserTransactionParams? params,
  });

  Future<CashTransactionManipulateModel> createCashTransactions({
    CashTransactionParams? params,
  });
}
