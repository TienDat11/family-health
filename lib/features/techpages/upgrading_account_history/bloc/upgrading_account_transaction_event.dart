part of 'upgrading_account_transaction_bloc.dart';

abstract class UpgradingAccountTransactionEvent extends BaseEvent {}

class FetchUpgradeAccountTransactionEvent
    extends UpgradingAccountTransactionEvent {}

class UpgradeAccountTransactionTabChangedEvent
    extends UpgradingAccountTransactionEvent {
  final TechnicianCashTransactionTab tab;

  UpgradeAccountTransactionTabChangedEvent({required this.tab});
}

class FilterUpgradeAccountTransactionEvent
    extends UpgradingAccountTransactionEvent {
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;

  FilterUpgradeAccountTransactionEvent({
    this.filterDateStart,
    this.filterDateEnd,
  });
}

class PerformSearchEvent extends UpgradingAccountTransactionEvent {
  final String searchTerm;
  PerformSearchEvent(this.searchTerm);
}
