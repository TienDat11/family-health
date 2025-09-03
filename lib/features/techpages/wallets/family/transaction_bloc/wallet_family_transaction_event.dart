part of 'wallet_family_transaction_bloc.dart';

class WalletFamilyTransactionEvent extends BaseEvent {}

class InitialWalletFamilyTransactionEvent
    extends WalletFamilyTransactionEvent {}

class ChangeTabWalletFamilyTransactionEvent
    extends WalletFamilyTransactionEvent {
  final TechnicianFamilyTransactionTab currentTab;

  ChangeTabWalletFamilyTransactionEvent({required this.currentTab});
}

class TechnicianFilterHistoryWalletFamilyTransactionEvent
    extends WalletFamilyTransactionEvent {
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;
  final TransactionType? filterTransactionType;
  final StatusTransactionHistoryType? filterTransactionStatus;

  TechnicianFilterHistoryWalletFamilyTransactionEvent({
    this.filterDateStart,
    this.filterDateEnd,
    this.filterTransactionStatus,
    this.filterTransactionType,
  });
}

class PerformSearchWalletFamilyEvent extends WalletFamilyTransactionEvent {
  final String searchTerm;
  PerformSearchWalletFamilyEvent(this.searchTerm);
}
