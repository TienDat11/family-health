part of 'technician_history_transaction_bloc.dart';

abstract class TechnicianHistoryTransactionEvent extends BaseEvent {}

class InitialTechnicianHistoryTransactionEvent
    extends TechnicianHistoryTransactionEvent {}

class TechnicianTransactionTabChangedEvent
    extends TechnicianHistoryTransactionEvent {
  final TechnicianTransactionTab currentTab;

  TechnicianTransactionTabChangedEvent({required this.currentTab});
}

class TechnicianFilterHistoryTransactionEvent
    extends TechnicianHistoryTransactionEvent {
  final DateTime? filterDateState;
  final DateTime? filterDateEnd;
  final TransactionType? filterTransactionType;
  final StatusTransactionHistoryType? filterTransactionStatus;

  TechnicianFilterHistoryTransactionEvent({
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
  });
}

class PerformSearchEvent extends TechnicianHistoryTransactionEvent {
  final String searchTerm;
  PerformSearchEvent(this.searchTerm);
}
