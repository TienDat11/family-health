import 'package:glasses/domain/entities/user_bank_entity.dart';

class TransactionManipulateEntity {
  final String code;
  final DateTime date;
  final String title;
  final String description;
  int? amount;
  UserBankEntity? bank;

  TransactionManipulateEntity({
    required this.code,
    required this.date,
    required this.title,
    required this.description,
    this.amount,
    this.bank,
  });
}

class CashTransactionManipulateEntity {
  final String code;
  final DateTime date;
  final String title;
  final String message;
  final int amount;

  CashTransactionManipulateEntity({
    required this.code,
    required this.date,
    required this.title,
    required this.message,
    required this.amount,
  });
}
