part of 'collaborator_wallet_commission_transaction_bloc.dart';

class CollaboratorWalletCommissionTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final dynamic currentTab;
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;
  final dynamic filterTransactionType;
  final dynamic filterTransactionStatus;

  Map<DateTime, List<TransactionEntity>> get monthTransactions {
    Map<DateTime, List<TransactionEntity>> grouped = {};
    for (var tx in transactions) {
      final key = DateTime(tx.date.year, tx.date.month, 1);
      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }
      grouped[key]!.add(tx);
    }
    return grouped;
  }

  CollaboratorWalletCommissionTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.transactions = const [],
    this.currentTab,
    this.filterDateStart,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
  });

  factory CollaboratorWalletCommissionTransactionState.initialize() {
    return CollaboratorWalletCommissionTransactionState(isInitialLoading: true);
  }

  CollaboratorWalletCommissionTransactionState clearFilter() {
    return CollaboratorWalletCommissionTransactionState(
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

  CollaboratorWalletCommissionTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<TransactionEntity>? transactions,
    dynamic currentTab,
    DateTime? filterDateStart,
    DateTime? filterDateEnd,
    dynamic filterTransactionType,
    dynamic filterTransactionStatus,
  }) {
    return CollaboratorWalletCommissionTransactionState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      transactions: transactions ?? this.transactions,
      currentTab: currentTab ?? this.currentTab,
      filterDateStart: filterDateStart ?? this.filterDateStart,
      filterDateEnd: filterDateEnd ?? this.filterDateEnd,
      filterTransactionType: filterTransactionType ?? this.filterTransactionType,
      filterTransactionStatus: filterTransactionStatus ?? this.filterTransactionStatus,
    );
  }
} 