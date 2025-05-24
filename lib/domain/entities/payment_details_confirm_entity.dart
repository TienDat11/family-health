class PaymentDetailsConfirmEntity {
  final bool isCashPayment;
  final bool isPayment;
  final String paymentContent;
  final int totalPrice;

  PaymentDetailsConfirmEntity({
    required this.isCashPayment,
    required this.isPayment,
    required this.paymentContent,
    required this.totalPrice,
  });
}
