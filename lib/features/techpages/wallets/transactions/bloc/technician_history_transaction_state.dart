part of 'technician_history_transaction_bloc.dart';

class TechnicianHistoryTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final TechnicianTransactionTab currentTab;
  final DateTime? filterDateState;
  final DateTime? filterDateEnd;
  final List<TransactionType> filterTransactionTypes;
  final List<StatusTransactionHistoryType> filterTransactionStatuses;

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
    this.filterTransactionTypes = const [],
    this.filterTransactionStatuses = const [],
  });

  factory TechnicianHistoryTransactionState.initialize() {
    return TechnicianHistoryTransactionState(isInitialLoading: true);
  }

  TechnicianHistoryTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    TechnicianTransactionTab? currentTab,
    List<TransactionEntity>? transactions,
    DateTime? filterDateState,
    DateTime? filterDateEnd,
    List<TransactionType>? filterTransactionTypes,
    List<StatusTransactionHistoryType>? filterTransactionStatuses,
  }) {
    return TechnicianHistoryTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      transactions: transactions ?? this.transactions,
      currentTab: currentTab ?? this.currentTab,
      filterDateState: filterDateState,
      filterDateEnd: filterDateEnd,
      filterTransactionTypes:
          filterTransactionTypes ?? this.filterTransactionTypes,
      filterTransactionStatuses:
          filterTransactionStatuses ?? this.filterTransactionStatuses,
    );
  }
}
