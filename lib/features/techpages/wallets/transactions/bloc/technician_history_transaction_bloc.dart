import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_history_transaction_event.dart';
part 'technician_history_transaction_state.dart';

class TechnicianHistoryTransactionBloc extends BaseBloc<
    TechnicianHistoryTransactionEvent, TechnicianHistoryTransactionState> {
  final GetHistoryTransactionsUseCase fetchHistoryTransactions;

  TechnicianHistoryTransactionBloc({
    required this.fetchHistoryTransactions,
  }) : super(TechnicianHistoryTransactionState.initialize()) {
    on<InitialTechnicianHistoryTransactionEvent>(_onInitialHistoryTransaction);
    on<TechnicianTransactionTabChangedEvent>(_onTransactionTabChanged);
    on<TechnicianFilterHistoryTransactionEvent>(_onFilterHistoryTransaction);
    on<PerformSearchEvent>(_onPerformSearch);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialTechnicianHistoryTransactionEvent event,
    Emitter<TechnicianHistoryTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isInitialLoading: true));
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

  FutureOr<void> _onTransactionTabChanged(
    TechnicianTransactionTabChangedEvent event,
    Emitter<TechnicianHistoryTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(currentTab: event.currentTab));
      emit(state.copyWith(isInitialLoading: true));
      emit(state.clearFilter());
      if (state.currentTab == TechnicianTransactionTab.napTienViFH) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.napTienViFH,
        ));
      } else if (state.currentTab == TechnicianTransactionTab.rutTienViFH) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.rutTienViFH,
        ));
      } else if (state.currentTab == TechnicianTransactionTab.nhanTienDichVu) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.nhanTienDichVu,
        ));
      } else if (state.currentTab ==
          TechnicianTransactionTab.napTienViHoaHong) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.napTienViHoaHong,
        ));
      } else if (state.currentTab ==
          TechnicianTransactionTab.rutTienViHoaHong) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.rutTienViHoaHong,
        ));
      } else if (state.currentTab == TechnicianTransactionTab.nhanTienHoaHong) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.nhanTienHoaHong,
        ));
      } else if (state.currentTab ==
          TechnicianTransactionTab.thanhToanTienMat) {
        fetchHistoryTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanTienMat,
        ));
      } else if (state.currentTab ==
          TechnicianTransactionTab.allHistoryTransactions) {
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
    TechnicianFilterHistoryTransactionEvent event,
    Emitter<TechnicianHistoryTransactionState> emit,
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

  FutureOr<void> _onPerformSearch(
    PerformSearchEvent event,
    Emitter<TechnicianHistoryTransactionState> emit,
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
      final transactions = await fetchHistoryTransactions.exec();
      emit(state.copyWith(
        isLoading: false,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isLoading: false));
    }
  }
}
