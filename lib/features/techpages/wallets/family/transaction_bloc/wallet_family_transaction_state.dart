part of 'wallet_family_transaction_bloc.dart';

class WalletFamilyTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final TechnicianFamilyTransactionTab currentTab;
  final DateTime? filterDateStart;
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

  WalletFamilyTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.transactions = const [],
    this.currentTab = TechnicianFamilyTransactionTab.all,
    this.filterDateStart,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
  });

  factory WalletFamilyTransactionState.initialize() {
    return WalletFamilyTransactionState(isInitialLoading: true);
  }

  WalletFamilyTransactionState filterClear() {
    return WalletFamilyTransactionState(
      isInitialLoading: isInitialLoading,
      isLoading: isLoading,
      errorMessage: errorMessage,
      transactions: transactions,
      currentTab: currentTab,
      filterDateStart: null,
      filterDateEnd: null,
      filterTransactionType: null,
      filterTransactionStatus: null,
    );
  }

  WalletFamilyTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<TransactionEntity>? transactions,
    TechnicianFamilyTransactionTab? currentTab,
    DateTime? filterDateStart,
    DateTime? filterDateEnd,
    TransactionType? filterTransactionType,
    StatusTransactionHistoryType? filterTransactionStatus,
  }) {
    return WalletFamilyTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      transactions: transactions ?? this.transactions,
      currentTab: currentTab ?? this.currentTab,
      filterDateStart: filterDateStart ?? this.filterDateStart,
      filterDateEnd: filterDateEnd ?? this.filterDateEnd,
      filterTransactionType:
          filterTransactionType ?? this.filterTransactionType,
      filterTransactionStatus:
          filterTransactionStatus ?? this.filterTransactionStatus,
    );
  }
}
