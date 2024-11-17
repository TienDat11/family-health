class VoucherEntity {
  final String id;
  final String code;
  final String name;
  final String description;
  final int percent;
  final int quantity;

  VoucherEntity({
    required this.id,
    required this.name,
    required this.code,
    required this.description,
    required this.percent,
    required this.quantity,
  });
}
