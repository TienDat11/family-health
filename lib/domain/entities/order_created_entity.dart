class OrderCreatedEntity {
  final String id;
  final String orderCode;
  final int totalNumberTurnPrize;
  final List<String> luckyNumberIds;
  final String? promotionCode;
  final DateTime? promotionDate;
  final int totalPrice;

  const OrderCreatedEntity({
    required this.id,
    required this.orderCode,
    this.promotionCode,
    this.promotionDate,
    this.totalPrice = 0,
    this.totalNumberTurnPrize = 0,
    this.luckyNumberIds = const [],
  });
}
