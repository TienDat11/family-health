import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/accumulate_commission_statistic_entity.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/commission_tier_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/commission_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'collaborator_wallet_commission_management_event.dart';
part 'collaborator_wallet_commission_management_state.dart';

class CollaboratorWalletCommissionManagementBloc extends BaseBloc<
    CollaboratorWalletCommissionManagementEvent,
    CollaboratorWalletCommissionManagementState> {
  final GetReferralCodeUseCase fetchReferralCode;
  final GetAccumulateCommissionStatisticUseCase
      fetchAccumulateCommissionStatistic;
  final StorageRepository localStorage;

  final GetCommissionsUseCase fetchCommissions;

  CollaboratorWalletCommissionManagementBloc({
    required this.fetchReferralCode,
    required this.fetchAccumulateCommissionStatistic,
    required this.localStorage,
    required this.fetchCommissions,
  }) : super(CollaboratorWalletCommissionManagementState.initialize()) {
    on<CollaboratorWalletCommissionManagementInitialEvent>(
        _onWalletCommissionInitial);
  }

  FutureOr<void> _onWalletCommissionInitial(
    CollaboratorWalletCommissionManagementInitialEvent event,
    Emitter<CollaboratorWalletCommissionManagementState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();

      const role = UserType.collaborator;
      emit(state.copyWith(role: role));

      if (profileId != null) {
        fetchAccumulateCommissionStatistic.setParams(profileId);
      }

      final futures = <Future>[];
      if (profileId != null) {
        futures.add(fetchAccumulateCommissionStatistic.exec());
      }
      futures.add(fetchCommissions.exec(role));

      final results = await Future.wait(futures);

      AccumulateCommissionStatisticEntity? statistic;
      List<CommissionTierEntity> tiers = const [];

      if (profileId != null) {
        statistic = results[0] as AccumulateCommissionStatisticEntity;
        tiers = results.length > 1
            ? results[1] as List<CommissionTierEntity>
            : const [];
      } else {
        tiers = results[0] as List<CommissionTierEntity>;
      }

      emit(state.copyWith(
        isInitialLoading: false,
        statistic: statistic,
        tiers: tiers,
      ));
    } catch (e) {
      LogUtils.e("msg:: ${e.toString()}");
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }
}
