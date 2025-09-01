part of 'collaborator_wallet_commission_transaction_bloc.dart';

enum CollaboratorCommissionTransactionTab {
  all,
  napTienViHoaHong,
  nhanTienHoaHong,
}

class CollaboratorWalletCommissionTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final CollaboratorCommissionTransactionTab currentTab;
  final DateTime? filterDateStart;
  final DateTime? filterDateEnd;
  final TransactionType? filterTransactionType;
  final StatusTransactionHistoryType? filterTransactionStatus;
  final String? searchTerm;

  Map<DateTime, List<TransactionEntity>> get monthTransactions {
    final Map<DateTime, List<TransactionEntity>> grouped = {};
    for (final tx in transactions) {
      final key = DateTime(tx.date.year, tx.date.month, 1);
      (grouped[key] ??= []).add(tx);
    }
    return grouped;
  }

  CollaboratorWalletCommissionTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.transactions = const [],
    this.currentTab = CollaboratorCommissionTransactionTab.all,
    this.filterDateStart,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
    this.searchTerm,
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
      searchTerm: null,
    );
  }

  CollaboratorWalletCommissionTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    List<TransactionEntity>? transactions,
    CollaboratorCommissionTransactionTab? currentTab,
    DateTime? filterDateStart,
    DateTime? filterDateEnd,
    TransactionType? filterTransactionType,
    StatusTransactionHistoryType? filterTransactionStatus,
    String? searchTerm,
  }) {
    return CollaboratorWalletCommissionTransactionState(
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
      searchTerm: searchTerm ?? this.searchTerm,
    );
  }
}
