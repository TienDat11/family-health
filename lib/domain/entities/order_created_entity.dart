class OrderCreatedEntity {
  final String id;
  final String orderCode;
  final String? promotionCode;
  final DateTime? promotionDate;
  final int totalPrice;

  OrderCreatedEntity({
    required this.id,
    required this.orderCode,
    this.promotionCode,
    this.promotionDate,
    this.totalPrice = 0,
  });
}
