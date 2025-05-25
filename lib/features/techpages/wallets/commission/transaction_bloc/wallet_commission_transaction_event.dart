part of 'wallet_commission_transaction_bloc.dart';

class WalletCommissionTransactionEvent extends BaseEvent {}

class InitialWalletCommissionTransactionEvent
    extends WalletCommissionTransactionEvent {}

class ChangeTabWalletCommissionTransactionEvent
    extends WalletCommissionTransactionEvent {
  final TechnicianCommissionTransactionTab currentTab;

  ChangeTabWalletCommissionTransactionEvent({required this.currentTab});
}

class TechnicianFilterHistoryWalletCommissionTransactionEvent
    extends WalletCommissionTransactionEvent {
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;

  TechnicianFilterHistoryWalletCommissionTransactionEvent({
    this.filterDateStart,
    this.filterDateEnd,
  });
}
