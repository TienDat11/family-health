import 'package:glasses/domain/enums/payment_method.dart';

class OrderSurchargeItemEntity {
  final String code;
  final String label;
  final int amount;

  const OrderSurchargeItemEntity({
    required this.code,
    required this.label,
    required this.amount,
  });
}

class OrderPaymentEntity {
  final int subtotal;
  final int discount;
  final String? voucherCode;
  final List<OrderSurchargeItemEntity> surcharges;
  final int? shippingFee;
  final int? onSiteFee;
  final int total;
  final PaymentMethod? paymentMethod;
  final String? transactionId;
  final bool isCashPayment;
  final bool isPayment;

  const OrderPaymentEntity({
    required this.subtotal,
    required this.discount,
    required this.voucherCode,
    required this.surcharges,
    required this.shippingFee,
    required this.onSiteFee,
    required this.total,
    required this.paymentMethod,
    required this.transactionId,
    required this.isCashPayment,
    required this.isPayment,
  });
}

