import 'package:glasses/domain/entities/user_bank_entity.dart';

enum WalletType {
  viFH,
  viHoaHong,
}

enum TransactionType {
  napTienViFH,
  rutTienViFH,
  napTienViHoaHong,
  rutTienViHoaHong,
  nhanTienDichVu,
  nhanTienHoaHong,
  thanhToanDonHang,
  thanhToanTienCoc,
  thanhToanTienMat,
  nangCapTaiKhoan,
}

class TransactionParams {
  final String bankId;
  final String userId;
  final int amount;
  final TransactionType type;
  final UserBankEntity bank;

  TransactionParams({
    required this.bankId,
    required this.userId,
    required this.amount,
    required this.type,
    required this.bank,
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
