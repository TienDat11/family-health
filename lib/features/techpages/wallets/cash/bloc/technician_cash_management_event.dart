part of 'technician_cash_management_bloc.dart';

abstract class TechnicianCashManagementEvent extends BaseEvent {}

class InitialTechnicianCashManagementEvent
    extends TechnicianCashManagementEvent {}

class TechnicianTechnicianCashManagementEvent
    extends TechnicianCashManagementEvent {
  final TechnicianTransactionTab currentTab;

  TechnicianTechnicianCashManagementEvent({required this.currentTab});
}

// class TechnicianFilterHistoryTransactionEvent
//     extends TechnicianCashTransactionEvent {
//   final DateTime? filterDateState;
//   final DateTime? filterDateEnd;
//   final List<TransactionType> filterTransactionTypes;
//   final List<StatusTransactionHistoryType> filterTransactionStatuses;
//
//   TechnicianFilterHistoryTransactionEvent({
//     this.filterDateState,
//     this.filterDateEnd,
//     this.filterTransactionTypes = const [],
//     this.filterTransactionStatuses = const [],
//   });
// }
