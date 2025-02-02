import 'dart:async';
import 'dart:ui';
import 'package:bloc/src/bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_avatar_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:image_picker/image_picker.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends BaseBloc<ProfileEvent, ProfileState> {
  final ProfileGetUseCase fetchProfile;
  final ChangeProfileUseCase fettchChangeProfile;
  final ChangeUserAvatarUseCase updateProfileAvatar;
  final StorageRepository storageRepository;
  final DeleteUserUseCase deleteProfile;

  ProfileBloc({
    required this.fetchProfile,
    required this.fettchChangeProfile,
    required this.updateProfileAvatar,
    required this.deleteProfile,
    required this.storageRepository,
  }) : super(ProfileState.initialize()) {
    on<ProfileEventInitialize>(_onInitialize);
    on<ProfileEventLogout>(_onLogout);
    on<SelectBirthdayEvent>(_onSelectBirthday);
    on<SelectAvatarImageEvent>(_onSelectAvatarImage);
    on<ValidateChanged>(_onValidateChanged);
    on<ProfileEventWithdraw>(_onWithdraw);
    on<ProfileRequestEvent>(_onChangedProfileRequest);
  }

  FutureOr<void> _onSelectBirthday(
    SelectBirthdayEvent event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(birthday: event.birthday));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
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

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(
        fullNameMessage: event.fullNameMessage,
        // phoneMessage: event.phoneMessage,
        genderMessage: event.genderMessage,
        emailMessage: event.emailMessage,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onChangedProfileRequest(
    ProfileRequestEvent event,
    Emitter<ProfileState> emit,
  ) async {
    String? fullName = event.fullName;
    String? email = event.email;
    String? gender = event.gender;
    String? birth = event.birth;

    if (email.isValidEmail) {
      try {
        emit(state.loading());
        if (state.profileImage != null) {
          updateProfileAvatar.setParams(ChangeAvatarParams(
            userId: storageRepository.getProfileId()!,
            file: state.profileImage!,
          ));
          await updateProfileAvatar.exec();
        }
        fettchChangeProfile.setParams(ChangeProfileParams(
          fullName: fullName,
          email: email,
          gender: gender,
          birth: birth,
        ));
        print("objecty23 {$birth}");
        await Future.delayed(const Duration(seconds: 3));
        await fettchChangeProfile.exec();
        emit(state.unloading());
        event.onSuccess?.call();
      } catch (e) {
        print("hii e $e");
        LogUtils.e("Exception: $e");
        emit(state.unloading());
        event.onFailure?.call();
      }
    } else {
      print("object112");
    }
  }

  FutureOr<void> _onSelectAvatarImage(
    SelectAvatarImageEvent event,
    Emitter<ProfileState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(profileImage: event.file));
    LogUtils.methodOut();
  }

  FutureOr<void> _onWithdraw(
    ProfileEventWithdraw event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.loading());
      await deleteProfile.exec();
      storageRepository.clear();
      emit(state.unloading());
      event.onWithdrawSuccess?.call();
    } on Exception catch (e) {
      event.onWithdrawFailure?.call();
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
