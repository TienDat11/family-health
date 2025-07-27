import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/upgrade_account_params.dart';
import 'package:glasses/domain/entities/manipulate_upgrade_account_entity.dart';
import 'package:glasses/domain/entities/upgrade_account_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/upgrade_account_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'upgrading_account_event.dart';
part 'upgrading_account_state.dart';

class UpgradingAccountBloc
    extends BaseBloc<UpgradingAccountEvent, UpgradingAccountState> {
  final FetchMonthlyAccountPackages fetchMonthlyAccountPackages;
  final FetchYearlyAccountPackages fetchYearlyAccountPackages;
  final UpgradeAccountPackageUseCase upgradeAccountPackageUseCase;
  UpgradingAccountBloc({
    required this.fetchMonthlyAccountPackages,
    required this.fetchYearlyAccountPackages,
    required this.upgradeAccountPackageUseCase,
  }) : super(UpgradingAccountState.initialize()) {
    on<FetchAccountPackagesEvent>(_onFetchAccountPackages);
    on<SelectMonthlyAccountPackagesEvent>(_onSelectMonthlyAccount);
    on<SelectYearlyAccountPackagesEvent>(_onSelectYearlyAccount);
    on<UpgradeAccountPackagesEvent>(_onUpgradeAccountPackage);
  }

  FutureOr<void> _onFetchAccountPackages(
    FetchAccountPackagesEvent event,
    Emitter<UpgradingAccountState> emit,
  ) async {
    try {
      emit(UpgradingAccountState.loading());
      final [months, years] = await Future.wait([
        fetchMonthlyAccountPackages.exec(),
        fetchYearlyAccountPackages.exec(),
      ]);
      emit(state.copyWith(months: months, years: years));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isInitialLoading: false));
    }
  }

  FutureOr<void> _onSelectMonthlyAccount(
    SelectMonthlyAccountPackagesEvent event,
    Emitter<UpgradingAccountState> emit,
  ) {
    final idx = state.months.indexWhere((e) => e.id == event.id);
    if (idx != -1) {
      emit(state.copyWith(monthSelected: state.months.elementAt(idx)));
    }
  }

  FutureOr<void> _onSelectYearlyAccount(
    SelectYearlyAccountPackagesEvent event,
    Emitter<UpgradingAccountState> emit,
  ) {
    final idx = state.years.indexWhere((e) => e.id == event.id);
    if (idx != -1) {
      emit(state.copyWith(yearSelected: state.years.elementAt(idx)));
    }
  }

  FutureOr<void> _onUpgradeAccountPackage(
    UpgradeAccountPackagesEvent event,
    Emitter<UpgradingAccountState> emit,
  ) async {
    if (state.isLoading) {
      return Future.value();
    }
    try {
      emit(state.copyWith(isLoading: true));
      upgradeAccountPackageUseCase.setParams(UpgradeAccountBody(
        userId: event.userId,
        amount: event.entity.currency,
        packageId: event.entity.id,
        walletId: event.walletId,
      ));
      final response = await upgradeAccountPackageUseCase.exec();
      event.onSuccess?.call(response);
    } catch (e) {
      event.onFailure?.call();
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }
}
