import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/features/pages/transaction/bloc/history_transaction_event.dart';
import 'package:glasses/features/pages/transaction/bloc/history_transaction_state.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class HistoryTransactionBloc
    extends BaseBloc<HistoryTransactionEvent, HistoryTransactionState> {
  final GetHistoryTransactionsUseCase fetchHistoryTransactions;

  HistoryTransactionBloc({
    required this.fetchHistoryTransactions,
  }) : super(HistoryTransactionState.initialize()) {
    on<InitialHistoryTransactionEvent>(_onInitialHistoryTransaction);
    on<TransactionTabChangedEvent>(_onTransactionTabChanged);
    on<FilterHistoryTransactionEvent>(_onFilterHistoryTransaction);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialHistoryTransactionEvent event,
    Emitter<HistoryTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isInitialLoading: true));
      List<TransactionEntity> transactions =
          await fetchHistoryTransactions.exec();
      LogUtils.d("TRANSACTIONS:::: ${transactions.length}");
      emit(state.copyWith(
        isInitialLoading: false,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onTransactionTabChanged(
    TransactionTabChangedEvent event,
    Emitter<HistoryTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(currentTab: event.currentTab));
      emit(state.copyWith(isInitialLoading: true));
      if (state.currentTab == TransactionTab.depositHistoryTransactions) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.napTienViFH,
        ));
      } else if (state.currentTab ==
          TransactionTab.receiveHistoryTransactions) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.nhanTienDichVu,
        ));
      } else if (state.currentTab ==
          TransactionTab.withdrawHistoryTransactions) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.rutTienViFH,
        ));
      } else if (state.currentTab == TransactionTab.allHistoryTransactions) {
        fetchHistoryTransactions.setParams(UserTransactionParams());
      }

      List<TransactionEntity> transactions =
          await fetchHistoryTransactions.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onFilterHistoryTransaction(
    FilterHistoryTransactionEvent event,
    Emitter<HistoryTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isInitialLoading: true));
      fetchHistoryTransactions.setParams(UserTransactionParams(
        startDate: event.filterDateState,
        endDate: event.filterDateEnd,
        type: event.filterTransactionTypes.firstOrNull,
        status: event.filterTransactionStatuses.firstOrNull,
      ));
      List<TransactionEntity> transactions =
          await fetchHistoryTransactions.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        filterDateState: event.filterDateState,
        filterDateEnd: event.filterDateEnd,
        filterTransactionTypes: event.filterTransactionTypes,
        filterTransactionStatuses: event.filterTransactionStatuses,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
