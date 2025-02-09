import 'dart:async';
import 'dart:ui';

import 'package:dio/dio.dart';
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
  final AddReferralCodeUseCase addReferralCode;
  final StorageRepository localStorage;

  AccumulatePointBloc({
    required this.fetchReferralCode,
    required this.addReferralCode,
    required this.localStorage,
  }) : super(AccumulatePointState.initialize()) {
    on<InitialAccumulatePointEvent>(_onInitialAccumulatePoint);
    on<AddAccumulateCodeEvent>(_onAddAccumulateCode);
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

  FutureOr<void> _onAddAccumulateCode(
    AddAccumulateCodeEvent event,
    Emitter<AccumulatePointState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final String? profileId = localStorage.getProfileId();
      if (profileId != null) {
        emit(state.copyWith(isLoading: true));
        addReferralCode.setParams(event.code);
        await addReferralCode.exec();
        fetchReferralCode.setParams(profileId);
        final AccumulateEntity? accumulate = await fetchReferralCode.exec();
        emit(state.copyWith(isLoading: false, accumulate: accumulate));
        event.onSuccess?.call();
      }
    } on DioException catch (e) {
      emit(state.copyWith(isLoading: false));
      event.onFailure?.call(e.response?.data['message']);
    } catch (e) {
      event.onFailure?.call(null);
    }
    LogUtils.methodOut();
  }
}
