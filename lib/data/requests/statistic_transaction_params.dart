import 'package:glasses/data/requests/transaction_params.dart';

class StatisticTransactionParams {
  final TransactionType? transactionType;
  final WalletType? walletType;
  final String? userId;

  StatisticTransactionParams({
    this.transactionType,
    this.walletType,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return {
      "transactionType": transactionType?.name,
      "walletType": walletType?.name,
      "userId": userId,
    };
  }
}
