import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/enums/user_type.dart';

class UserTransactionParams {
  final DateTime? startDate;
  final DateTime? endDate;
  final TransactionType? type;
  final WalletType? walletType;
  final StatusTransactionHistoryType? status;
  final String? search;

  UserTransactionParams({
    this.type,
    this.status,
    this.startDate,
    this.endDate,
    this.walletType,
    this.search,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type?.name,
      'status': status?.name,
      'startDate': startDate,
      'endDate': endDate,
      'walletType': walletType?.name,
      'search': search,
    };
  }
}
