import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_cash_transaction_event.dart';
part 'technician_cash_transaction_state.dart';

class TechnicianCashTransactionBloc extends BaseBloc<
    TechnicianCashTransactionEvent, TechnicianCashTransactionState> {
  final GetHistoryTransactionsUseCase fetchTransactions;
  TechnicianCashTransactionBloc({
    required this.fetchTransactions,
  }) : super(TechnicianCashTransactionState.initialize()) {
    on<InitialTechnicianCashTransactionEvent>(_onInitialHistoryTransaction);
    on<TechnicianTechnicianCashTransactionEvent>(_onTransactionTabChanged);
    on<TechnicianFilterHistoryCashTransactionEvent>(
        _onFilterHistoryTransaction);
    on<PerformSearchEvent>(_onPerformSearch);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialTechnicianCashTransactionEvent event,
    Emitter<TechnicianCashTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isInitialLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        type: TransactionType.thanhToanTienMat,
        walletType: WalletType.viFH,
      ));
      final transactions = await fetchTransactions.exec();
      emit(state.copyWith(transactions: transactions));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onTransactionTabChanged(
    TechnicianTechnicianCashTransactionEvent event,
    Emitter<TechnicianCashTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(currentTab: event.currentTab));
      emit(state.copyWith(isLoading: true));
      if (state.currentTab == TechnicianCashTransactionTab.all) {
        fetchTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanTienMat,
          walletType: WalletType.viFH,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab == TechnicianCashTransactionTab.completed) {
        fetchTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanTienMat,
          walletType: WalletType.viFH,
          status: StatusTransactionHistoryType.hoanThanh,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab == TechnicianCashTransactionTab.progressing) {
        fetchTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanTienMat,
          walletType: WalletType.viFH,
          status: StatusTransactionHistoryType.dangXuLy,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab == TechnicianCashTransactionTab.failed) {
        fetchTransactions.setParams(UserTransactionParams(
          type: TransactionType.thanhToanTienMat,
          walletType: WalletType.viFH,
          status: StatusTransactionHistoryType.thatBai,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      }
      List<TransactionEntity> transactions = await fetchTransactions.exec();
      emit(state.copyWith(
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onFilterHistoryTransaction(
    TechnicianFilterHistoryCashTransactionEvent event,
    Emitter<TechnicianCashTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        type: TransactionType.thanhToanDonHang,
        walletType: WalletType.viFH,
        status: state.status,
        startDate: event.filterDateStart,
        endDate: event.filterDateEnd,
      ));
      List<TransactionEntity> transactions = await fetchTransactions.exec();
      emit(state.copyWith(
        isLoading: false,
        filterDateStart: event.filterDateStart,
        filterDateEnd: event.filterDateEnd,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onPerformSearch(
    PerformSearchEvent event,
    Emitter<TechnicianCashTransactionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        startDate: state.filterDateStart,
        endDate: state.filterDateEnd,
        status: state.status,
        search: event.searchTerm,
      ));
      final transactions = await fetchTransactions.exec();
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
