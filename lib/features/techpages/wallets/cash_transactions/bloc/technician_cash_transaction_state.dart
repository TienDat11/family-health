part of 'technician_cash_transaction_bloc.dart';

class TechnicianCashTransactionState extends BaseBlocState {
  List<UserBankEntity>? banks;

  final List<TransactionEntity> transactions;
  final TechnicianCashTransactionTab currentTab;
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;

  StatusTransactionHistoryType? get status {
    if (currentTab == TechnicianCashTransactionTab.completed) {
      return StatusTransactionHistoryType.hoanThanh;
    }
    if (currentTab == TechnicianCashTransactionTab.progressing) {
      return StatusTransactionHistoryType.dangXuLy;
    }
    if (currentTab == TechnicianCashTransactionTab.failed) {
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

  TechnicianCashTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.banks,
    this.transactions = const [],
    this.currentTab = TechnicianCashTransactionTab.all,
    this.filterDateStart,
    this.filterDateEnd,
  });

  factory TechnicianCashTransactionState.initialize() {
    return TechnicianCashTransactionState(isInitialLoading: true);
  }

  TechnicianCashTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<UserBankEntity>? banks,
    List<TransactionEntity>? transactions,
    TechnicianCashTransactionTab? currentTab,
    DateTime? filterDateStart,
    DateTime? filterDateEnd,
  }) {
    return TechnicianCashTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      banks: banks ?? this.banks,
      transactions: transactions ?? this.transactions,
      currentTab: currentTab ?? this.currentTab,
      filterDateStart: filterDateStart ?? this.filterDateStart,
      filterDateEnd: filterDateEnd ?? this.filterDateEnd,
    );
  }
}
