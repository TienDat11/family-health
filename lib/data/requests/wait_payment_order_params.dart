class WaitPaymentOrderParams {
  final String technicianId;
  final int limited;
  final int offset;
  bool? isPayment;
  bool? isCashPayment;

  WaitPaymentOrderParams({
    required this.technicianId,
    required this.limited,
    required this.offset,
    this.isPayment,
    this.isCashPayment,
  });

  Map<String, dynamic> toJson() {
    return {
      "technicianId": technicianId,
      "limit": limited,
      "offset": offset,
      "isPayment": isPayment,
      "isCashPayment": isCashPayment,
    };
  }
}
