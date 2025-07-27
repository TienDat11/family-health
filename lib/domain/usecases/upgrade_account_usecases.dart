import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/manipulate_upgrade_account_model.dart';
import 'package:glasses/data/models/transaction_model.dart';
import 'package:glasses/data/models/upgrade_account_model.dart';
import 'package:glasses/data/requests/upgrade_account_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/manipulate_upgrade_account_entity.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/domain/repositories/transaction_repository.dart';
import 'package:glasses/domain/repositories/upgrade_account_repository.dart';

class FetchMonthlyAccountPackages extends UseCase<List<UpgradeAccountEntity>> {
  final UpgradeAccountRepository repository;
  FetchMonthlyAccountPackages({required this.repository});

  @override
  Future<List<UpgradeAccountEntity>> exec() async {
    final result = await repository.getMonthlyPackages();
    return result.items.map((e) => e.toEntity()).toList();
  }
}

class FetchYearlyAccountPackages extends UseCase<List<UpgradeAccountEntity>> {
  final UpgradeAccountRepository repository;
  FetchYearlyAccountPackages({required this.repository});

  @override
  Future<List<UpgradeAccountEntity>> exec() async {
    final result = await repository.getYearlyPackages();
    return result.items.map((e) => e.toEntity()).toList();
  }
}

class UpgradeAccountPackageUseCase
    extends UseCaseParams<ManipulateUpgradeAccountEntity, UpgradeAccountBody> {
  final UpgradeAccountRepository repository;
  late UpgradeAccountBody params;

  UpgradeAccountPackageUseCase({required this.repository});

  @override
  Future<ManipulateUpgradeAccountEntity> exec() async {
    final result = await repository.upgradeAccountPackage(params: params);
    return result.toEntity();
  }

  @override
  void setParams(UpgradeAccountBody params) {
    this.params = params;
  }
}

class FetchUpgradeAccountTransactionsUseCase
    extends UseCaseParams<List<TransactionEntity>, UserTransactionParams> {
  final TransactionRepository repository;
  late UserTransactionParams params;

  FetchUpgradeAccountTransactionsUseCase({required this.repository});

  @override
  Future<List<TransactionEntity>> exec() async {
    final response = await repository.getHistoryTransactions(params: params);
    return response.items.map((e) => e.toEntity()).toList();
  }

  @override
  void setParams(UserTransactionParams params) {
    this.params = params;
  }
}
