import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/data/requests/user_transaction_params.dart';
import 'package:glasses/domain/entities/transaction_entity.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/bank_usecases.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'wallet_commission_withdraw_event.dart';
part 'wallet_commission_withdraw_state.dart';

class WalletCommissionWithdrawBloc extends BaseBloc<
    WalletCommissionWithdrawEvent, WalletCommissionWithdrawState> {
  final GetUserBanksUseCase fetchUserBanks;
  final TransactionManipulateWithWalletUseCase manipulateWithWallet;
  final StorageRepository storage;

  WalletCommissionWithdrawBloc({
    required this.fetchUserBanks,
    required this.manipulateWithWallet,
    required this.storage,
  }) : super(WalletCommissionWithdrawState.initialize()) {
    on<InitialWalletCommissionWithdrawEvent>(_onInitialHistoryTransaction);
    on<UserBankSelectedWalletCommissionWithdrawEvent>(_onUserBankSelected);
    on<WithdrawMoneyFromWalletCommissionEvent>(_onWithdrawMoneyFromWallet);
  }

  FutureOr<void> _onInitialHistoryTransaction(
    InitialWalletCommissionWithdrawEvent event,
    Emitter<WalletCommissionWithdrawState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final banks = await fetchUserBanks.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        banks: banks,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUserBankSelected(
    UserBankSelectedWalletCommissionWithdrawEvent event,
    Emitter<WalletCommissionWithdrawState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(bankSelected: event.entity));
    LogUtils.methodOut();
  }

  FutureOr<void> _onWithdrawMoneyFromWallet(
    WithdrawMoneyFromWalletCommissionEvent event,
    Emitter<WalletCommissionWithdrawState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      int? amount = int.tryParse(event.value);
      String? profileId = storage.getProfileId();
      if (amount == null || profileId == null || state.bankSelected == null) {
        LogUtils.e("$amount $profileId ${state.bankSelected}");
        event.onAddMoneyFailure?.call(null);
        return;
      }
      emit(state.copyWith(isLoading: true));
      manipulateWithWallet.setParams(TransactionParams(
        bankId: state.bankSelected!.id,
        userId: profileId,
        amount: amount,
        type: TransactionType.rutTienViHoaHong,
        bank: state.bankSelected!,
      ));
      final TransactionManipulateEntity entity =
          await manipulateWithWallet.exec();
      event.onAddMoneySuccess?.call(entity);
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      event.onAddMoneyFailure?.call(e);
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }
}
