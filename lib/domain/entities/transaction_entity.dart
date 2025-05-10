import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/enums/user_type.dart';

enum TransactionProcessType {
  hoanThanh,
  thatBai,
  dangXuLy,
  duyet,
  tuChoi,
}

class TransactionEntity {
  final String id;
  final String code;
  final DateTime date;
  final String title;
  final String description;
  final int amount;
  final TransactionType? type;
  final StatusTransactionHistoryType? status;

  TransactionEntity({
    required this.id,
    required this.code,
    required this.date,
    required this.title,
    required this.description,
    required this.amount,
    this.type,
    this.status,
  });
}
