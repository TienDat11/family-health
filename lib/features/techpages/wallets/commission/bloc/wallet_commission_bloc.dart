import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/commission_layer_entity.dart';
import 'package:glasses/domain/entities/commission_tier_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/commission_usecases.dart';
import 'package:glasses/domain/usecases/get_commission_layers_usecase.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:pinput/pinput.dart';

part 'wallet_commission_event.dart';
part 'wallet_commission_state.dart';

class WalletCommissionBloc
    extends BaseBloc<WalletCommissionEvent, WalletCommissionState> {
  final GetReferralCodeUseCase fetchReferralCode;
  final GetAccumulateCommissionStatisticUseCase fetchAccumulateCommissionStatistic;
  final StorageRepository localStorage;
  final GetCommissionLayersUseCase fetchCommissions;
  final GetCommissionsUseCase fetchCommissions_2;

  WalletCommissionBloc({
    required this.fetchReferralCode,
    required this.fetchAccumulateCommissionStatistic,
    required this.localStorage,
    required this.fetchCommissions,
    required this.fetchCommissions_2,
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

      const role = UserType.technician;
      emit(state.copyWith(role: role));

      if (profileId != null) {
        fetchAccumulateCommissionStatistic.setParams(profileId);
      }

      final futures = <Future>[];
      if (profileId != null) {
        futures.add(fetchAccumulateCommissionStatistic.exec());
      }
      futures.add(fetchCommissions.exec(role));
      futures.add(fetchCommissions_2.exec(role));

      final results = await Future.wait(futures);

      AccumulateCommissionStatisticEntity? statistic;
      List<CommissionLayerEntity> tiers = const [];
      List<CommissionTierEntity> tiers_2 = const [];

      if (profileId != null) {
        statistic = results[0] as AccumulateCommissionStatisticEntity;
        tiers = results.length > 1
            ? results[1] as List<CommissionLayerEntity>
            : const [];
        tiers_2 = results.length > 2 ? results[2] as List<CommissionTierEntity> : const [];
      } else {
        tiers = results[0] as List<CommissionLayerEntity>;
      }

      emit(state.copyWith(
        isInitialLoading: false,
        statistic: statistic,
        tiers: tiers,
        tiers_2: tiers_2
      ));
    } catch (e) {
      LogUtils.e("msg:: ${e.toString()}");
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }
}