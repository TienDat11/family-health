part of 'technician_history_transaction_bloc.dart';

class TechnicianHistoryTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final TechnicianTransactionTab currentTab;
  final DateTime? filterDateState;
  final DateTime? filterDateEnd;
  final TransactionType? filterTransactionType;
  final StatusTransactionHistoryType? filterTransactionStatus;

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

  TechnicianHistoryTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.currentTab = TechnicianTransactionTab.allHistoryTransactions,
    this.transactions = const [],
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
  });

  factory TechnicianHistoryTransactionState.initialize() {
    return TechnicianHistoryTransactionState(isInitialLoading: true);
  }

  TechnicianHistoryTransactionState clearFilter() {
    return TechnicianHistoryTransactionState(
      isInitialLoading: isInitialLoading,
      isLoading: isLoading,
      errorMessage: errorMessage,
      transactions: transactions,
      currentTab: currentTab,
      filterDateState: null,
      filterDateEnd: null,
      filterTransactionType: null,
      filterTransactionStatus: null,
    );
  }

  TechnicianHistoryTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    TechnicianTransactionTab? currentTab,
    List<TransactionEntity>? transactions,
    DateTime? filterDateState,
    DateTime? filterDateEnd,
    TransactionType? filterTransactionType,
    StatusTransactionHistoryType? filterTransactionStatus,
  }) {
    return TechnicianHistoryTransactionState(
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
    );
  }
}
