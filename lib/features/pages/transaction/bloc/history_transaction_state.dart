import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';

class HistoryTransactionState extends BaseBlocState {
  final List<TransactionEntity> transactions;
  final TransactionTab currentTab;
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

  HistoryTransactionState({
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
    this.currentTab = TransactionTab.allHistoryTransactions,
    this.transactions = const [],
    this.filterDateState,
    this.filterDateEnd,
    this.filterTransactionType,
    this.filterTransactionStatus,
  });

  factory HistoryTransactionState.initialize() {
    return HistoryTransactionState(isInitialLoading: true);
  }

  HistoryTransactionState copyWith({
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
    TransactionTab? currentTab,
    List<TransactionEntity>? transactions,
    DateTime? filterDateState,
    DateTime? filterDateEnd,
    TransactionType? filterTransactionType,
    StatusTransactionHistoryType? filterTransactionStatus,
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
    );
  }
}
