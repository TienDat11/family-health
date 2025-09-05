import 'dart:async';

import 'package:dio/dio.dart';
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

part 'wallet_family_transaction_event.dart';
part 'wallet_family_transaction_state.dart';

class WalletFamilyTransactionBloc extends BaseBloc<WalletFamilyTransactionEvent,
    WalletFamilyTransactionState> {
  final GetHistoryTransactionsUseCase fetchTransactions;
  WalletFamilyTransactionBloc({
    required this.fetchTransactions,
  }) : super(WalletFamilyTransactionState.initialize()) {
    on<InitialWalletFamilyTransactionEvent>(_onInitialHistoryTransaction);
    on<ChangeTabWalletFamilyTransactionEvent>(_onTransactionTabChanged);
    on<TechnicianFilterHistoryWalletFamilyTransactionEvent>(
        _onFilterHistoryTransaction);
    on<PerformSearchWalletFamilyEvent>(_onPerformSearch);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialWalletFamilyTransactionEvent event,
    Emitter<WalletFamilyTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isInitialLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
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
    ChangeTabWalletFamilyTransactionEvent event,
    Emitter<WalletFamilyTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(currentTab: event.currentTab));
      emit(state.filterClear());
      emit(state.copyWith(isLoading: true));
      if (state.currentTab == TechnicianFamilyTransactionTab.all) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viFH,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab ==
          TechnicianFamilyTransactionTab.napTienViFH) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viFH,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
          type: TransactionType.napTienViFH,
        ));
      } else if (state.currentTab ==
          TechnicianFamilyTransactionTab.rutTienViFH) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viFH,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
          type: TransactionType.rutTienViFH,
        ));
      } else if (state.currentTab ==
          TechnicianFamilyTransactionTab.nhanTienDichVu) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viFH,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
          type: TransactionType.nhanTienDichVu,
        ));
      } else if (state.currentTab ==
          TechnicianFamilyTransactionTab.thanhToanTienMat) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viFH,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
          type: TransactionType.thanhToanTienMat,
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
    TechnicianFilterHistoryWalletFamilyTransactionEvent event,
    Emitter<WalletFamilyTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        walletType: WalletType.viFH,
        status: event.filterTransactionStatus,
        type: event.filterTransactionType,
        startDate: event.filterDateStart,
        endDate: event.filterDateEnd,
      ));
      List<TransactionEntity> transactions = await fetchTransactions.exec();
      emit(state.copyWith(
        isLoading: false,
        currentTab: TechnicianFamilyTransactionTab.all,
        filterDateStart: event.filterDateStart,
        filterDateEnd: event.filterDateEnd,
        transactions: transactions,
        filterTransactionType: event.filterTransactionType,
        filterTransactionStatus: event.filterTransactionStatus,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onPerformSearch(
    PerformSearchWalletFamilyEvent event,
    Emitter<WalletFamilyTransactionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        startDate: state.filterDateStart,
        endDate: state.filterDateEnd,
        status: state.filterTransactionStatus,
        type: state.filterTransactionType,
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
