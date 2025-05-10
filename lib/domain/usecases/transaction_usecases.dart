import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/transaction_manipulate_model.dart';
import 'package:glasses/data/models/transaction_model.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/repositories/transaction_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TransactionManipulateWithWalletUseCase
    extends UseCaseParams<TransactionManipulateEntity, TransactionParams> {
  final TransactionRepository repository;

  TransactionManipulateWithWalletUseCase({
    required this.repository,
  });

  late TransactionParams params;

  @override
  Future<TransactionManipulateEntity> exec() async {
    final model = await repository.manipulate(params: params);
    TransactionManipulateEntity entity = model.toEntity();
    entity.amount = params.amount;
    entity.bank = params.bank;
    return entity;
  }

  @override
  void setParams(TransactionParams params) {
    this.params = params;
  }
}

class GetHistoryTransactionsUseCase
    extends UseCaseParams<List<TransactionEntity>, UserTransactionParams> {
  final TransactionRepository repository;
  GetHistoryTransactionsUseCase({
    required this.repository,
  });

  @override
  Future<List<TransactionEntity>> exec() async {
    ApiListResponse<TransactionModel> response =
        await repository.getHistoryTransactions(
      params: params,
    );
    LogUtils.d("getHistoryTransactions__RESPONSES::: $response");
    return response.items.map((e) => e.toEntity()).toList();
  }

  UserTransactionParams? params;

  @override
  void setParams(UserTransactionParams params) {
    this.params = params;
  }
}
