import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/bank_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/features/pages/wallet/bloc/family_wallet_event.dart';
import 'package:glasses/features/pages/wallet/bloc/family_wallet_state.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class FamilyWalletBloc extends BaseBloc<FamilyWalletEvent, FamilyWalletState> {
  final GetUserBanksUseCase fetchUserBanks;
  final ProfileGetUseCase fetchProfile;
  final TransactionManipulateWithWalletUseCase manipulateWithWallet;
  final StorageRepository storage;

  FamilyWalletBloc({
    required this.storage,
    required this.fetchProfile,
    required this.fetchUserBanks,
    required this.manipulateWithWallet,
  }) : super(FamilyWalletState.initialize()) {
    on<InitialFamilyWalletEvent>(_onInitialFamilyWallet);
    on<UserBankSelectedEvent>(_onUserBankSelected);
    on<AddMoneyToWalletEvent>(_onAddMoneyToWallet);
    on<WithdrawMoneyToWalletEvent>(_onWithdrawMoneyToWallet);
  }

  FutureOr<void> _onInitialFamilyWallet(
    InitialFamilyWalletEvent event,
    Emitter<FamilyWalletState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final banks = await fetchUserBanks.exec();
      final profile = await fetchProfile.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        banks: banks,
        wallet: profile.wallet?.model?.toEntity(),
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUserBankSelected(
    UserBankSelectedEvent event,
    Emitter<FamilyWalletState> emit,
  ) {
    emit(state.copyWith(bankSelected: event.entity));
  }

  FutureOr<void> _onAddMoneyToWallet(
    AddMoneyToWalletEvent event,
    Emitter<FamilyWalletState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      int? amount = int.tryParse(event.value);
      String? profileId = storage.getProfileId();
      if (amount == null || profileId == null || state.bankSelected == null) {
        LogUtils.e("$amount $profileId ${state.bankSelected}");
        event.onAddMoneyFailure?.call();
        return;
      }
      emit(state.copyWith(isLoading: true));
      manipulateWithWallet.setParams(TransactionParams(
        bankId: state.bankSelected!.id,
        userId: profileId,
        amount: amount,
        type: TransactionType.napTienViFH,
        bank: state.bankSelected!,
      ));
      final TransactionManipulateEntity entity =
          await manipulateWithWallet.exec();
      event.onAddMoneySuccess?.call(entity);
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      event.onAddMoneyFailure?.call();
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

  FutureOr<void> _onWithdrawMoneyToWallet(
    WithdrawMoneyToWalletEvent event,
    Emitter<FamilyWalletState> emit,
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
        type: TransactionType.rutTienViFH,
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
