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

part 'collaborator_wallet_commission_transaction_event.dart';
part 'collaborator_wallet_commission_transaction_state.dart';

class CollaboratorWalletCommissionTransactionBloc extends BaseBloc<
    CollaboratorWalletCommissionTransactionEvent,
    CollaboratorWalletCommissionTransactionState> {
  final GetHistoryTransactionsUseCase fetchTransactions;
  CollaboratorWalletCommissionTransactionBloc({
    required this.fetchTransactions,
  }) : super(CollaboratorWalletCommissionTransactionState.initialize()) {
    on<InitialCollaboratorWalletCommissionTransactionEvent>(
        _onInitialHistoryTransaction);
    on<ChangeTabCollaboratorWalletCommissionTransactionEvent>(
        _onTransactionTabChanged);
    on<CollaboratorFilterHistoryWalletCommissionTransactionEvent>(
        _onFilterHistoryTransaction);
    on<CollaboratorPerformSearchEvent>(_onPerformSearch);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialCollaboratorWalletCommissionTransactionEvent event,
    Emitter<CollaboratorWalletCommissionTransactionState> emit,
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
    ChangeTabCollaboratorWalletCommissionTransactionEvent event,
    Emitter<CollaboratorWalletCommissionTransactionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(currentTab: event.currentTab));
      emit(state.copyWith(isLoading: true));
      emit(state.clearFilter());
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
    CollaboratorFilterHistoryWalletCommissionTransactionEvent event,
    Emitter<CollaboratorWalletCommissionTransactionState> emit,
  ) async {
    LogUtils.methodOut();
  }

  FutureOr<void> _onPerformSearch(
    CollaboratorPerformSearchEvent event,
    Emitter<CollaboratorWalletCommissionTransactionState> emit,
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
