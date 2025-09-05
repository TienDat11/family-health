import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/upgrade_account_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'upgrading_account_transaction_event.dart';
part 'upgrading_account_transaction_state.dart';

class UpgradingAccountTransactionBloc extends BaseBloc<
    UpgradingAccountTransactionEvent, UpgradingAccountTransactionState> {
  final FetchUpgradeAccountTransactionsUseCase fetchUpgradeAccountTransactions;
  UpgradingAccountTransactionBloc({
    required this.fetchUpgradeAccountTransactions,
  }) : super(UpgradingAccountTransactionState.initialize()) {
    on<FetchUpgradeAccountTransactionEvent>(_onFetchUpgradeAccountTransactions);
    on<UpgradeAccountTransactionTabChangedEvent>(_onChangeTab);
    on<FilterUpgradeAccountTransactionEvent>(_onFilterTransactions);
    on<PerformSearchEvent>(_onPerformSearch);
  }

  FutureOr<void> _onFetchUpgradeAccountTransactions(
    FetchUpgradeAccountTransactionEvent event,
    Emitter<UpgradingAccountTransactionState> emit,
  ) async {
    try {
      emit(state.loading());

      fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
        type: TransactionType.nangCapTaiKhoan,
      ));

      List<TransactionEntity> transactions =
          await fetchUpgradeAccountTransactions.exec();
      emit(state.copyWith(transactions: transactions));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.unloading());
    }
  }

  FutureOr<void> _onChangeTab(
    UpgradeAccountTransactionTabChangedEvent event,
    Emitter<UpgradingAccountTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(tab: event.tab));
      emit(state.copyWith(isLoading: true));
      emit(state.clearFilter());
      if (state.tab == TechnicianCashTransactionTab.all) {
        fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
          type: TransactionType.nangCapTaiKhoan,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.tab == TechnicianCashTransactionTab.completed) {
        fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
          type: TransactionType.nangCapTaiKhoan,
          status: StatusTransactionHistoryType.hoanThanh,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.tab == TechnicianCashTransactionTab.progressing) {
        fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
          type: TransactionType.nangCapTaiKhoan,
          status: StatusTransactionHistoryType.dangXuLy,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.tab == TechnicianCashTransactionTab.failed) {
        fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
          type: TransactionType.nangCapTaiKhoan,
          status: StatusTransactionHistoryType.thatBai,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      }
      List<TransactionEntity> transactions =
          await fetchUpgradeAccountTransactions.exec();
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

  FutureOr<void> _onFilterTransactions(
    FilterUpgradeAccountTransactionEvent event,
    Emitter<UpgradingAccountTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
        type: TransactionType.nangCapTaiKhoan,
        startDate: event.filterDateStart,
        endDate: event.filterDateEnd,
        status: state.status,
      ));
      List<TransactionEntity> transactions =
          await fetchUpgradeAccountTransactions.exec();
      emit(state.copyWith(
        isLoading: false,
        filterDateStart: event.filterDateStart,
        filterDateEnd: event.filterDateEnd,
        transactions: transactions,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onPerformSearch(
    PerformSearchEvent event,
    Emitter<UpgradingAccountTransactionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchUpgradeAccountTransactions.setParams(UserTransactionParams(
        startDate: state.filterDateStart,
        endDate: state.filterDateEnd,
        search: event.searchTerm,
        status: state.status,
      ));
      final transactions = await fetchUpgradeAccountTransactions.exec();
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
