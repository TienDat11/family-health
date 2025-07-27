import 'package:flutter/material.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_svgs.dart';

extension TransactionTypeExtension on TransactionType {
  String get icon {
    switch (this) {
      case TransactionType.thanhToanTienMat:
      case TransactionType.thanhToanDonHang:
      case TransactionType.thanhToanTienCoc:
      case TransactionType.nangCapTaiKhoan:
        return UISvgs.servicePayment;
      case TransactionType.napTienViFH:
      case TransactionType.napTienViHoaHong:
      case TransactionType.nhanTienDichVu:
      case TransactionType.nhanTienHoaHong:
        return UISvgs.addMoneyWallet;
      case TransactionType.rutTienViFH:
      case TransactionType.rutTienViHoaHong:
        return UISvgs.receiveCommission;
      default:
        return '';
    }
  }
}

extension StatusTransactionHistoryTypeX on StatusTransactionHistoryType {
  Color get statusColor {
    switch (this) {
      case StatusTransactionHistoryType.hoanThanh:
      case StatusTransactionHistoryType.duyet:
        return UIColors.green500;
      case StatusTransactionHistoryType.dangXuLy:
        return UIColors.yellow500;
      case StatusTransactionHistoryType.thatBai:
      case StatusTransactionHistoryType.tuChoi:
        return UIColors.red500;
      default:
        return UIColors.text;
    }
  }

  String get icon {
    switch (this) {
      case StatusTransactionHistoryType.hoanThanh:
      case StatusTransactionHistoryType.duyet:
        return UISvgs.succeedSvg;
      case StatusTransactionHistoryType.dangXuLy:
        return UISvgs.warningSvg;
      case StatusTransactionHistoryType.thatBai:
      case StatusTransactionHistoryType.tuChoi:
        return UISvgs.wrongSvg;
      default:
        return '';
    }
  }
}
