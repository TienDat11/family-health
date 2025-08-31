import 'package:flutter/cupertino.dart';
import 'package:glasses/features/shared/ui_strings.dart';

mixin Localizable {
  String localized(BuildContext context);
}

enum TechnicianImageType {
  anhCaNhan("anhCaNhan"),
  anhCccd("anhCaNhan");

  const TechnicianImageType(this.value);

  final String value;
}

enum UserType with Localizable {
  client("client"),
  technician("technician"),
  collaborator("collaborator");

  const UserType(this.value);

  final String value;

  // Method to parse a string into an OrderStatus
  static UserType fromValue(String? value) {
    return UserType.values.firstWhere(
      (status) => status.value == value,
      orElse: () => UserType.client,
    );
  }

  @override
  String localized(BuildContext context) {
    switch (this) {
      case UserType.client:
        return context.client;
      case UserType.technician:
        return context.technician;
      case UserType.collaborator:
        return context.collaborator;
    }
  }
}

enum Gender with Localizable {
  male,
  female,
  other;

  static Gender parse(String? s) {
    if (s == male.name) {
      return Gender.male;
    }
    if (s == female.name) {
      return Gender.female;
    }
    return Gender.other;
  }

  @override
  String localized(BuildContext context) {
    switch (this) {
      case Gender.male:
        return context.male;
      case Gender.female:
        return context.female;
      case Gender.other:
        return context.other;
    }
  }
}

class GenderModel {
  String data;
  String display;

  GenderModel({required this.data, required this.display});
}

enum TechnicianMode with Localizable {
  nearby,
  favorite;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TechnicianMode.nearby:
        return context.nearby;
      case TechnicianMode.favorite:
        return context.saved;
    }
  }
}

enum TechnicianTransactionTab with Localizable {
  allHistoryTransactions,
  napTienViFH,
  napTienViHoaHong,
  rutTienViFH,
  rutTienViHoaHong,
  nhanTienDichVu,
  nhanTienHoaHong,
  thanhToanTienMat;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TechnicianTransactionTab.allHistoryTransactions:
        return context.allHistoryTransactions;
      case TechnicianTransactionTab.napTienViFH:
        return context.fhWalletDepositHistoryTransactions;
      case TechnicianTransactionTab.napTienViHoaHong:
        return context.commissionWalletDepositHistoryTransactions;
      case TechnicianTransactionTab.rutTienViFH:
        return context.fhWalletWithdrawHistoryTransactions;
      case TechnicianTransactionTab.rutTienViHoaHong:
        return context.commissionWalletWithdrawHistoryTransactions;
      case TechnicianTransactionTab.thanhToanTienMat:
        return context.paidHistoryTransactions;
      case TechnicianTransactionTab.nhanTienDichVu:
        return context.fhWalletReceiveHistoryTransactions;
      case TechnicianTransactionTab.nhanTienHoaHong:
        return context.commissionWalletReceiveHistoryTransactions;
    }
  }
}

enum TechnicianCashTransactionTab with Localizable {
  all,
  completed,
  progressing,
  failed;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TechnicianCashTransactionTab.all:
        return context.all;
      case TechnicianCashTransactionTab.completed:
        return context.completed;
      case TechnicianCashTransactionTab.progressing:
        return context.processing;
      case TechnicianCashTransactionTab.failed:
        return context.failed;
    }
  }
}

enum TechnicianFamilyTransactionTab with Localizable {
  all,
  napTienViFH,
  rutTienViFH,
  nhanTienDichVu,
  thanhToanTienMat;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TechnicianFamilyTransactionTab.all:
        return context.all;
      case TechnicianFamilyTransactionTab.napTienViFH:
        return context.depositHistoryTransactions;
      case TechnicianFamilyTransactionTab.rutTienViFH:
        return context.withdrawHistoryTransactions;
      case TechnicianFamilyTransactionTab.nhanTienDichVu:
        return context.receiveHistoryTransactions;
      case TechnicianFamilyTransactionTab.thanhToanTienMat:
        return context.paidHistoryTransactions;
    }
  }
}

enum TechnicianCommissionTransactionTab with Localizable {
  all,
  napTienViHoaHong,
  rutTienViHoaHong,
  nhanTienHoaHong;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TechnicianCommissionTransactionTab.all:
        return context.all;
      case TechnicianCommissionTransactionTab.rutTienViHoaHong:
        return context.withdrawHistoryTransactions;
      case TechnicianCommissionTransactionTab.napTienViHoaHong:
        return context.depositHistoryTransactions;
      case TechnicianCommissionTransactionTab.nhanTienHoaHong:
        return context.receiveHistoryTransactions;
    }
  }
}

enum HistoryTransactionTab with Localizable {
  all,
  napTienViFH,
  rutTienViFH,
  napTienViHoaHong,
  rutTienViHoaHong,
  nhanTienDichVu,
  nhanTienHoaHong,
  thanhToanTienCoc,
  thanhToanDonHang;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case HistoryTransactionTab.all:
        return context.allHistoryTransactions;
      case HistoryTransactionTab.napTienViFH:
        return context.fhWalletDepositHistoryTransactions;
      case HistoryTransactionTab.rutTienViFH:
        return context.fhWalletWithdrawHistoryTransactions;
      case HistoryTransactionTab.nhanTienDichVu:
        return context.fhWalletReceiveHistoryTransactions;
      case HistoryTransactionTab.napTienViHoaHong:
        return context.commissionWalletDepositHistoryTransactions;
      case HistoryTransactionTab.rutTienViHoaHong:
        return context.fhWalletWithdrawHistoryTransactions;
      case HistoryTransactionTab.nhanTienHoaHong:
        return context.fhWalletReceiveHistoryTransactions;
      case HistoryTransactionTab.thanhToanDonHang:
        return context.paidHistoryTransactions;
      case HistoryTransactionTab.thanhToanTienCoc:
        return context.depositPaymentHistoryTransactions;
    }
  }
}

enum TransactionHistoryType with Localizable {
  withdraw,
  deposit,
  receive;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TransactionHistoryType.withdraw:
        return context.withdraw;
      case TransactionHistoryType.deposit:
        return context.deposit;
      case TransactionHistoryType.receive:
        return context.receive;
    }
  }
}

enum StatusTransactionHistoryType with Localizable {
  hoanThanh,
  thatBai,
  dangXuLy,
  duyet,
  tuChoi;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case StatusTransactionHistoryType.hoanThanh:
        return context.successTransaction;
      case StatusTransactionHistoryType.thatBai:
        return context.failureTransaction;
      case StatusTransactionHistoryType.dangXuLy:
        return context.pendingTransaction;
      case StatusTransactionHistoryType.duyet:
        return context.successTransaction;
      case StatusTransactionHistoryType.tuChoi:
        return context.failureTransaction;
    }
  }
}

enum QualityOfServiceComplainType with Localizable {
  unprofessional,
  productNotOfGuaranteedQuality,
  serviceTimeNotCorrect,
  notPerformAsAgreed,
  other;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case QualityOfServiceComplainType.unprofessional:
        return context.unprofessional;
      case QualityOfServiceComplainType.productNotOfGuaranteedQuality:
        return context.productNotOfGuaranteedQuality;
      case QualityOfServiceComplainType.serviceTimeNotCorrect:
        return context.serviceTimeNotCorrect;
      case QualityOfServiceComplainType.notPerformAsAgreed:
        return context.notPerformAsAgreed;
      case QualityOfServiceComplainType.other:
        return context.other;
    }
  }
}

enum TransactionComplainType with Localizable {
  paymentIssue,
  transferFailed,
  incorrectAmount,
  duplicateTransaction,
  technicalIssue,
  other;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case TransactionComplainType.paymentIssue:
        return context.paymentIssue;
      case TransactionComplainType.transferFailed:
        return context.transferFailed;
      case TransactionComplainType.incorrectAmount:
        return context.incorrectAmount;
      case TransactionComplainType.duplicateTransaction:
        return context.duplicateTransaction;
      case TransactionComplainType.technicalIssue:
        return context.technicalIssue;
      case TransactionComplainType.other:
        return context.other;
    }
  }
}

enum ComplainIssueType with Localizable {
  staffIssue,
  serviceQuality,
  paymentProblem,
  technicalProblem,
  other;

  @override
  String localized(BuildContext context) {
    switch (this) {
      case ComplainIssueType.staffIssue:
        return context.staffIssue;
      case ComplainIssueType.serviceQuality:
        return context.serviceQuality;
      case ComplainIssueType.paymentProblem:
        return context.paymentProblem;
      case ComplainIssueType.technicalProblem:
        return context.technicalProblem;
      case ComplainIssueType.other:
        return context.other;
    }
  }
}
