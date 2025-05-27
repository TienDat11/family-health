import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/requests/statistic_transaction_params.dart';
import 'package:glasses/data/requests/transaction_params.dart';
import 'package:glasses/domain/entities/fh_wallet_entity.dart';
import 'package:glasses/domain/entities/statistic_transaction_entity.dart';
import 'package:glasses/domain/entities/transaction_manipulate_entity.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/bank_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_country_usecases.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'family_wallet_management_event.dart';
part 'family_wallet_management_state.dart';

class FamilyWalletManagementBloc
    extends BaseBloc<FamilyWalletManagementEvent, FamilyWalletManagementState> {
  final EventBus _eventBus = EventBus();
  final GetUserBanksUseCase fetchUserBanks;
  final ProfileGetUseCase fetchProfile;
  final TransactionManipulateWithWalletUseCase manipulateWithWallet;
  final StorageRepository storage;
  final TechnicianStatisticsTransactionUseCases fetchFhWalletStatistic;

  FamilyWalletManagementBloc({
    required this.storage,
    required this.fetchUserBanks,
    required this.fetchProfile,
    required this.manipulateWithWallet,
    required this.fetchFhWalletStatistic,
  }) : super(FamilyWalletManagementState.initialize()) {
    on<InitialFamilyWalletManagementEvent>(_onInitialFamilyWallet);
    on<UserBankSelectedManagementEvent>(_onUserBankSelected);
    on<AddMoneyToWalletManagementEvent>(_onAddMoneyToWallet);
    on<WithdrawMoneyToWalletManagementEvent>(_onWithdrawMoneyToWallet);
  }

  FutureOr<void> _onInitialFamilyWallet(
    InitialFamilyWalletManagementEvent event,
    Emitter<FamilyWalletManagementState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final banks = await fetchUserBanks.exec();
      final profile = await fetchProfile.exec();
      fetchFhWalletStatistic.setParams(StatisticTransactionParams(
        userId: storage.getProfileId(),
        walletType: WalletType.viFH,
      ));

      final fhWalletStatistic = await fetchFhWalletStatistic.exec();
      if (profile.wallet?.model?.toEntity() != null) {
        _eventBus.emitFhWalletUpdate(profile.wallet!.model!.toEntity());
      }

      emit(state.copyWith(
        isInitialLoading: false,
        banks: banks,
        wallet: profile.wallet?.model?.toEntity(),
        statistic: fhWalletStatistic,
      ));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUserBankSelected(
    UserBankSelectedManagementEvent event,
    Emitter<FamilyWalletManagementState> emit,
  ) {
    emit(state.copyWith(bankSelected: event.entity));
  }

  FutureOr<void> _onAddMoneyToWallet(
    AddMoneyToWalletManagementEvent event,
    Emitter<FamilyWalletManagementState> emit,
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
    WithdrawMoneyToWalletManagementEvent event,
    Emitter<FamilyWalletManagementState> emit,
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
