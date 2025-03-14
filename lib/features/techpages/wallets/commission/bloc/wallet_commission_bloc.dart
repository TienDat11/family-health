import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'wallet_commission_event.dart';
part 'wallet_commission_state.dart';

class WalletCommissionBloc
    extends BaseBloc<WalletCommissionEvent, WalletCommissionState> {
  final GetReferralCodeUseCase fetchReferralCode;
  final GetAccumulateCommissionStatisticUseCase
      fetchAccumulateCommissionStatistic;
  final StorageRepository localStorage;

  WalletCommissionBloc({
    required this.fetchReferralCode,
    required this.fetchAccumulateCommissionStatistic,
    required this.localStorage,
  }) : super(WalletCommissionState.initialize()) {
    on<WalletCommissionInitialEvent>(_onWalletCommissionInitial);
  }

  FutureOr<void> _onWalletCommissionInitial(
    WalletCommissionInitialEvent event,
    Emitter<WalletCommissionState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();
      if (profileId != null) {
        fetchAccumulateCommissionStatistic.setParams(profileId);
        final AccumulateCommissionStatisticEntity statistic =
            await fetchAccumulateCommissionStatistic.exec();
        emit(state.copyWith(
          isInitialLoading: false,
          statistic: statistic,
        ));
      }
    } catch (e) {
      LogUtils.e("msg:: ${e.toString()}");
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }
}
