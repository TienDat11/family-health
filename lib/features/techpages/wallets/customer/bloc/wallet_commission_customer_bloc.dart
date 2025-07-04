import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'wallet_commission_customer_event.dart';
part 'wallet_commission_customer_state.dart';

class WalletCommissionCustomerBloc extends BaseBloc<
    WalletCommissionCustomerEvent, WalletCommissionCustomerState> {
  final GetAccumulateHistoryUseCase fetchAccumulateHistories;
  final StorageRepository localStorage;

  WalletCommissionCustomerBloc({
    required this.fetchAccumulateHistories,
    required this.localStorage,
  }) : super(WalletCommissionCustomerState.initialize()) {
    on<WalletCommissionCustomerInitialEvent>(_onWalletCommissionInitial);
  }

  FutureOr<void> _onWalletCommissionInitial(
    WalletCommissionCustomerInitialEvent event,
    Emitter<WalletCommissionCustomerState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();
      if (profileId != null) {
        emit(state.copyWith(isInitialLoading: true));
        fetchAccumulateHistories.setParams(profileId);
        fetchAccumulateHistories.setDateTime(event.datetime);
        fetchAccumulateHistories.setStatus(event.status);
        fetchAccumulateHistories.setRoleUserEnterCode("client");
        List<AccumulateHistoryEntity> histories =
            await fetchAccumulateHistories.exec();
        emit(state.copyWith(
          isInitialLoading: false,
          datetime: event.datetime,
          status: event.status,
          histories: histories,
        ));
      }
    } catch (e) {
      LogUtils.e("msg:: ${e.toString()}");
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }
}
