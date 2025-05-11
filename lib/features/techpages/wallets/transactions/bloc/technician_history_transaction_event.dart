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
  final List<TransactionType> filterTransactionTypes;
  final List<StatusTransactionHistoryType> filterTransactionStatuses;

  TechnicianFilterHistoryTransactionEvent({
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionTypes = const [],
    this.filterTransactionStatuses = const [],
  });
}
