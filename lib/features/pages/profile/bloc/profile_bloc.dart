import 'dart:async';
import 'dart:ui';

import 'package:bloc/src/bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends BaseBloc<ProfileEvent, ProfileState> {
  final ProfileGetUseCase fetchProfile;
  final DeleteUserUseCase deleteProfile;
  final StorageRepository storageRepository;

  ProfileBloc({
    required this.fetchProfile,
    required this.deleteProfile,
    required this.storageRepository,
  }) : super(ProfileState.initialize()) {
    on<ProfileEventInitialize>(_onInitialize);
    on<ProfileEventLogout>(_onLogout);
    on<ProfileEventWithdraw>(_onWithdraw);
  }

  FutureOr<void> _onInitialize(
    ProfileEventInitialize event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      UserModel profile = await fetchProfile.exec();
      LogUtils.d("profile: ${profile.toString()}");
      emit(state.copyWith(profile: profile, isInitialLoading: false));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onLogout(
    ProfileEventLogout event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.loading());
      storageRepository.clear();
      await Future.delayed(const Duration(seconds: 3));
      emit(state.unloading());
      event.onLogoutSuccess?.call();
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      event.onLogoutFailure?.call();
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onWithdraw(
    ProfileEventWithdraw event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.loading());
      deleteProfile.setParams(event.profileId);
      await deleteProfile.exec();
      storageRepository.clear();
      emit(state.unloading());
      event.onWithdrawSuccess?.call();
    } on Exception catch (e) {
      LogUtils.e(e.toString());
      event.onWithdrawFailure?.call();
    }
    LogUtils.methodOut();
  }
}
