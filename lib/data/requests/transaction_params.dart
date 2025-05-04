enum TransactionType {
  napTienViFH,
  rutTienViFH,
  napTienViHoaHong,
  rutTienViHoaHong,
  nhanTienDichVu,
  nhanTienHoaHong,
  thanhToanDonHang
}

class TransactionParams {
  final String bankId;
  final String userId;
  final int amount;
  final TransactionType type;

  TransactionParams({
    required this.bankId,
    required this.userId,
    required this.amount,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      "bankId": bankId,
      "userId": userId,
      "amount": amount,
      "type": type.name,
    };
  }
}
