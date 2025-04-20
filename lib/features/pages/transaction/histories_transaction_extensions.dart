import 'package:flutter/material.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_svgs.dart';

extension TransactionHistoryTypeX on TransactionHistoryType {
  String get icon {
    switch (this) {
      case TransactionHistoryType.withdraw:
        return UISvgs.servicePayment;
      case TransactionHistoryType.deposit:
        return UISvgs.addMoneyWallet;
      case TransactionHistoryType.receive:
        return UISvgs.receiveCommission;
      default:
        return '';
    }
  }
}

extension StatusTransactionHistoryTypeX on StatusTransactionHistoryType {
  Color get statusColor {
    switch (this) {
      case StatusTransactionHistoryType.successTransaction:
        return UIColors.green500;
      case StatusTransactionHistoryType.pendingTransaction:
        return UIColors.yellow500;
      case StatusTransactionHistoryType.failureTransaction:
        return UIColors.red500;
      default:
        return UIColors.text;
    }
  }

  String get icon {
    switch (this) {
      case StatusTransactionHistoryType.successTransaction:
        return UISvgs.succeedSvg;
      case StatusTransactionHistoryType.pendingTransaction:
        return UISvgs.warningSvg;
      case StatusTransactionHistoryType.failureTransaction:
        return UISvgs.wrongSvg;
      default:
        return '';
    }
  }
}
