import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';

class HistoryTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final HistoryTransactionTab currentTab;
  final DateTime? filterDateState;
  final DateTime? filterDateEnd;
  final TransactionType? filterTransactionType;
  final StatusTransactionHistoryType? filterTransactionStatus;
  final String? searchTerm;

  Map<DateTime, List<TransactionEntity>> get monthTransactions {
    Map<DateTime, List<TransactionEntity>> grouped = {};

    for (var tx in transactions) {
      // Tạo key dạng DateTime: yyyy-MM-01 00:00:00.000
      final key = DateTime(tx.date.year, tx.date.month, 1);

      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }
      grouped[key]!.add(tx);
    }

    return grouped;
  }

  HistoryTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.currentTab = HistoryTransactionTab.all,
    this.transactions = const [],
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
    this.searchTerm,
  });

  factory HistoryTransactionState.initialize() {
    return HistoryTransactionState(isInitialLoading: true);
  }

  HistoryTransactionState clearFilter() {
    return HistoryTransactionState(
      isInitialLoading: isInitialLoading,
      isLoading: isLoading,
      errorMessage: errorMessage,
      transactions: transactions,
      currentTab: currentTab,
      filterDateState: null,
      filterDateEnd: null,
      filterTransactionType: null,
      filterTransactionStatus: null,
      searchTerm: null,
    );
  }

  HistoryTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    HistoryTransactionTab? currentTab,
    List<TransactionEntity>? transactions,
    DateTime? filterDateState,
    DateTime? filterDateEnd,
    TransactionType? filterTransactionType,
    StatusTransactionHistoryType? filterTransactionStatus,
    String? searchTerm,
  }) {
    return HistoryTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      transactions: transactions ?? this.transactions,
      currentTab: currentTab ?? this.currentTab,
      filterDateState: filterDateState,
      filterDateEnd: filterDateEnd,
      filterTransactionType:
          filterTransactionType ?? this.filterTransactionType,
      filterTransactionStatus:
          filterTransactionStatus ?? this.filterTransactionStatus,
      searchTerm: searchTerm ?? this.searchTerm,
    );
  }
}
