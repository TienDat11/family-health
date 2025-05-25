import 'package:glasses/domain/enums/user_type.dart';

class CashTransactionParams {
  final String userId;
  final String walletId;
  final String orderTechnicianId;
  final int amount;

  CashTransactionParams({
    required this.userId,
    required this.walletId,
    required this.orderTechnicianId,
    required this.amount,
  });

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "walletId": walletId,
      "orderTechnicianId": orderTechnicianId,
      "amount": amount,
      "type": "thanhToanTienMat"
    };
  }
}
