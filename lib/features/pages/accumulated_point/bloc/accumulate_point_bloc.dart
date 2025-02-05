import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'accumulate_point_event.dart';
part 'accumulate_point_state.dart';

class AccumulatePointBloc
    extends BaseBloc<AccumulatePointEvent, AccumulatePointState> {
  final GetReferralCodeUseCase fetchReferralCode;
  final StorageRepository localStorage;

  AccumulatePointBloc({
    required this.fetchReferralCode,
    required this.localStorage,
  }) : super(AccumulatePointState.initialize()) {
    on<InitialAccumulatePointEvent>(_onInitialAccumulatePoint);
  }

  FutureOr<void> _onInitialAccumulatePoint(
    InitialAccumulatePointEvent event,
    Emitter<AccumulatePointState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();
      if (profileId != null) {
        fetchReferralCode.setParams(profileId);
        final AccumulateEntity? accumulate = await fetchReferralCode.exec();

        emit(state.copyWith(
          isInitialLoading: false,
          accumulate: accumulate,
        ));
      }
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
