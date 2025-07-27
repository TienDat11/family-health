part of 'upgrading_account_transaction_bloc.dart';

class UpgradingAccountTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final TechnicianCashTransactionTab tab;
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;

  UpgradingAccountTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.transactions = const [],
    this.tab = TechnicianCashTransactionTab.all,
    this.filterDateStart,
    this.filterDateEnd,
  });

  StatusTransactionHistoryType? get status {
    if (tab == TechnicianCashTransactionTab.completed) {
      return StatusTransactionHistoryType.hoanThanh;
    }
    if (tab == TechnicianCashTransactionTab.progressing) {
      return StatusTransactionHistoryType.dangXuLy;
    }
    if (tab == TechnicianCashTransactionTab.failed) {
      return StatusTransactionHistoryType.thatBai;
    }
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

  factory UpgradingAccountTransactionState.initialize() {
    return UpgradingAccountTransactionState(isInitialLoading: false);
  }

  UpgradingAccountTransactionState loading() {
    return copyWith(isInitialLoading: true);
  }

  UpgradingAccountTransactionState unloading() {
    return copyWith(isInitialLoading: false);
  }

  UpgradingAccountTransactionState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    List<TransactionEntity>? transactions,
    TechnicianCashTransactionTab? tab,
    DateTime? filterDateStart,
    DateTime? filterDateEnd,
  }) {
    return UpgradingAccountTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      transactions: transactions ?? this.transactions,
      tab: tab ?? this.tab,
      filterDateStart: filterDateStart ?? this.filterDateStart,
      filterDateEnd: filterDateEnd ?? this.filterDateEnd,
    );
  }

  UpgradingAccountTransactionState clearFilter() {
    return UpgradingAccountTransactionState(
      isInitialLoading: isInitialLoading,
      isLoading: isLoading,
      errorMessage: errorMessage,
      transactions: transactions,
      tab: tab,
      filterDateStart: null,
      filterDateEnd: null,
      // filterTransactionType: null,
      // filterTransactionStatus: null,
    );
  }
}
