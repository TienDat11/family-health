import 'package:glasses/domain/enums/order_status.dart';

class WaitPaymentOrderParams {
  final String technicianId;
  final int limited;
  final int offset;
  bool? isPayment;
  bool? isCashPayment;
  OrderStatus? technicianStatus;

  WaitPaymentOrderParams({
    required this.technicianId,
    required this.limited,
    required this.offset,
    this.isPayment,
    this.isCashPayment,
    this.technicianStatus,
  });

  Map<String, dynamic> toJson() {
    return {
      "technicianId": technicianId,
      "limit": limited,
      "offset": offset,
      "isPayment": isPayment,
      "isCashPayment": isCashPayment,
      "technicianStatus": technicianStatus?.value,
    };
  }
}
