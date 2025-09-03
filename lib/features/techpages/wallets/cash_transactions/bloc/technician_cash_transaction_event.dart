part of 'technician_cash_transaction_bloc.dart';

abstract class TechnicianCashTransactionEvent extends BaseEvent {}

class InitialTechnicianCashTransactionEvent
    extends TechnicianCashTransactionEvent {}

class TechnicianTechnicianCashTransactionEvent
    extends TechnicianCashTransactionEvent {
  final TechnicianCashTransactionTab currentTab;

  TechnicianTechnicianCashTransactionEvent({required this.currentTab});
}

class TechnicianFilterHistoryCashTransactionEvent
    extends TechnicianCashTransactionEvent {
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;

  TechnicianFilterHistoryCashTransactionEvent({
    this.filterDateStart,
    this.filterDateEnd,
  });
}

class PerformSearchEvent extends TechnicianCashTransactionEvent {
  final String searchTerm;
  PerformSearchEvent(this.searchTerm);
}
