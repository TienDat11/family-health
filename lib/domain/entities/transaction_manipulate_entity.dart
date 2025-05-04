class TransactionManipulateEntity {
  final String code;
  final DateTime date;
  final String title;
  final String description;
  int? amount;

  TransactionManipulateEntity({
    required this.code,
    required this.date,
    required this.title,
    required this.description,
    this.amount,
  });
}
