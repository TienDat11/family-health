part of 'wallet_commission_transaction_bloc.dart';

class WalletCommissionTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final TechnicianCommissionTransactionTab currentTab;
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;

  StatusTransactionHistoryType? get status {
    // if (currentTab == TechnicianCommissionTransactionTab.received) {
    //   return StatusTransactionHistoryType.hoanThanh;
    // }
    // if (currentTab == TechnicianCommissionTransactionTab.progressing) {
    //   return StatusTransactionHistoryType.dangXuLy;
    // }
    // if (currentTab == TechnicianCommissionTransactionTab.failed) {
    //   return StatusTransactionHistoryType.thatBai;
    // }
    return null;
  }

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

  WalletCommissionTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.transactions = const [],
    this.currentTab = TechnicianCommissionTransactionTab.all,
    this.filterDateStart,
    this.filterDateEnd,
  });

  factory WalletCommissionTransactionState.initialize() {
    return WalletCommissionTransactionState(isInitialLoading: true);
  }

  WalletCommissionTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<TransactionEntity>? transactions,
    TechnicianCommissionTransactionTab? currentTab,
    DateTime? filterDateStart,
    DateTime? filterDateEnd,
  }) {
    return WalletCommissionTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      transactions: transactions ?? this.transactions,
      currentTab: currentTab ?? this.currentTab,
      filterDateStart: filterDateStart ?? this.filterDateStart,
      filterDateEnd: filterDateEnd ?? this.filterDateEnd,
    );
  }
}
