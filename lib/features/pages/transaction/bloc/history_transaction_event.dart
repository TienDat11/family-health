import 'package:glasses/core/base_event.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/enums/user_type.dart';

abstract class HistoryTransactionEvent extends BaseEvent {}

class InitialHistoryTransactionEvent extends HistoryTransactionEvent {}

class TransactionTabChangedEvent extends HistoryTransactionEvent {
  final HistoryTransactionTab currentTab;

  TransactionTabChangedEvent({required this.currentTab});
}

class FilterHistoryTransactionEvent extends HistoryTransactionEvent {
  final DateTime? filterDateState;
  final DateTime? filterDateEnd;
  final TransactionType? filterTransactionType;
  final StatusTransactionHistoryType? filterTransactionStatus;

  FilterHistoryTransactionEvent({
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
  });
}

class UpdateSearchTermEvent extends HistoryTransactionEvent {
  final String searchTerm;

  UpdateSearchTermEvent(this.searchTerm);
}
