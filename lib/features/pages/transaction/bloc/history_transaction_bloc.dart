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
    on<UpdateSearchTermEvent>(_onUpdateSearchTerm);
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
      emit(state.clearFilter());
      if (state.currentTab == HistoryTransactionTab.napTienViFH) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.napTienViFH,
        ));
      } else if (state.currentTab == HistoryTransactionTab.rutTienViFH) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.rutTienViFH,
        ));
      } else if (state.currentTab == HistoryTransactionTab.nhanTienDichVu) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.nhanTienDichVu,
        ));
      } else if (state.currentTab == HistoryTransactionTab.napTienViHoaHong) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.napTienViHoaHong,
        ));
      } else if (state.currentTab == HistoryTransactionTab.rutTienViHoaHong) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.rutTienViHoaHong,
        ));
      } else if (state.currentTab == HistoryTransactionTab.nhanTienHoaHong) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.nhanTienHoaHong,
        ));
      } else if (state.currentTab == HistoryTransactionTab.thanhToanTienCoc) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanTienCoc,
        ));
      } else if (state.currentTab == HistoryTransactionTab.thanhToanDonHang) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanDonHang,
        ));
      } else if (state.currentTab == HistoryTransactionTab.all) {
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
        type: event.filterTransactionType,
        status: event.filterTransactionStatus,
      ));
      List<TransactionEntity> transactions =
          await fetchHistoryTransactions.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        filterDateState: event.filterDateState,
        filterDateEnd: event.filterDateEnd,
        filterTransactionType: event.filterTransactionType,
        filterTransactionStatus: event.filterTransactionStatus,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUpdateSearchTerm(
    UpdateSearchTermEvent event,
    Emitter<HistoryTransactionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchHistoryTransactions.setParams(UserTransactionParams(
        startDate: state.filterDateState,
        endDate: state.filterDateEnd,
        type: state.filterTransactionType,
        status: state.filterTransactionStatus,
        search: event.searchTerm,
      ));
      List<TransactionEntity> transactions =
          await fetchHistoryTransactions.exec();
      emit(state.copyWith(
        isLoading: false,
        searchTerm: event.searchTerm,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isLoading: false));
    }
  }
}
