import 'package:glasses/core/base_event.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/enums/user_type.dart';

abstract class HistoryTransactionEvent extends BaseEvent {}

class InitialHistoryTransactionEvent extends HistoryTransactionEvent {}

class TransactionTabChangedEvent extends HistoryTransactionEvent {
  final TransactionTab currentTab;

  TransactionTabChangedEvent({required this.currentTab});
}

class FilterHistoryTransactionEvent extends HistoryTransactionEvent {
  final DateTime? filterDateState;
  final DateTime? filterDateEnd;
  final List<TransactionType> filterTransactionTypes;
  final List<StatusTransactionHistoryType> filterTransactionStatuses;

  FilterHistoryTransactionEvent({
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionTypes = const [],
    this.filterTransactionStatuses = const [],
  });
}
