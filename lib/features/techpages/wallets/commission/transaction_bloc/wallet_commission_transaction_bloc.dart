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

part 'wallet_commission_transaction_event.dart';
part 'wallet_commission_transaction_state.dart';

class WalletCommissionTransactionBloc extends BaseBloc<
    WalletCommissionTransactionEvent, WalletCommissionTransactionState> {
  final GetHistoryTransactionsUseCase fetchTransactions;
  WalletCommissionTransactionBloc({
    required this.fetchTransactions,
  }) : super(WalletCommissionTransactionState.initialize()) {
    on<InitialWalletCommissionTransactionEvent>(_onInitialHistoryTransaction);
    on<ChangeTabWalletCommissionTransactionEvent>(_onTransactionTabChanged);
    on<TechnicianFilterHistoryWalletCommissionTransactionEvent>(
        _onFilterHistoryTransaction);
    on<PerformSearchEvent>(_onPerformSearch);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialWalletCommissionTransactionEvent event,
    Emitter<WalletCommissionTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isInitialLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        walletType: WalletType.viHoaHong,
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
    ChangeTabWalletCommissionTransactionEvent event,
    Emitter<WalletCommissionTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(currentTab: event.currentTab));
      emit(state.copyWith(isLoading: true));
      emit(state.clearFilter());
      if (state.currentTab == TechnicianCommissionTransactionTab.all) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viHoaHong,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab ==
          TechnicianCommissionTransactionTab.napTienViHoaHong) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viHoaHong,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab ==
          TechnicianCommissionTransactionTab.napTienViHoaHong) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viHoaHong,
          startDate: state.filterDateStart,
          endDate: state.filterDateEnd,
        ));
      } else if (state.currentTab ==
          TechnicianCommissionTransactionTab.nhanTienHoaHong) {
        fetchTransactions.setParams(UserTransactionParams(
          walletType: WalletType.viHoaHong,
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
    TechnicianFilterHistoryWalletCommissionTransactionEvent event,
    Emitter<WalletCommissionTransactionState> emit,
  ) async {
    // LogUtils.methodIn();
    // try {
    //   emit(state.copyWith(isLoading: true));
    //   fetchTransactions.setParams(UserTransactionParams(
    //     type: TransactionType.thanhToanDonHang,
    //     walletType: WalletType.viFH,
    //     status: state.status,
    //     startDate: event.filterDateStart,
    //     endDate: event.filterDateEnd,
    //   ));
    //   List<TransactionEntity> transactions = await fetchTransactions.exec();
    //   emit(state.copyWith(
    //     isLoading: false,
    //     filterDateStart: event.filterDateStart,
    //     filterDateEnd: event.filterDateEnd,
    //     transactions: transactions,
    //   ));
    // } catch (e) {
    //   LogUtils.e(e.toString());
    // }
    LogUtils.methodOut();
  }

  FutureOr<void> _onPerformSearch(
    PerformSearchEvent event,
    Emitter<WalletCommissionTransactionState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      fetchTransactions.setParams(UserTransactionParams(
        walletType: WalletType.viHoaHong,
        startDate: state.filterDateStart,
        endDate: state.filterDateEnd,
        type: state.filterTransactionType,
        status: state.filterTransactionStatus,
        search: event.searchTerm,
      ));
      final transactions = await fetchTransactions.exec();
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
