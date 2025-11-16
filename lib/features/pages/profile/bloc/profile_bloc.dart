import 'dart:async';
import 'dart:ui';
import 'package:bloc/src/bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_avatar_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:image_picker/image_picker.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends BaseBloc<ProfileEvent, ProfileState> {
  final EventBus _eventBus = EventBus();
  final ProfileGetUseCase fetchProfile;
  final ProfileQRCodeGetUseCase fetchQRCode;
  final ProfileQRCodeDownloadUseCase downloadQRCode;
  final ChangeProfileUseCase fettchChangeProfile;
  final ChangeUserAvatarUseCase updateProfileAvatar;
  final StorageRepository storageRepository;
  final DeleteUserUseCase deleteProfile;
  final ClearDeviceIdUseCase clearDeviceId;

  ProfileBloc({
    required this.fetchProfile,
    required this.fetchQRCode,
    required this.downloadQRCode,
    required this.fettchChangeProfile,
    required this.updateProfileAvatar,
    required this.deleteProfile,
    required this.storageRepository,
    required this.clearDeviceId,
  }) : super(ProfileState.initialize()) {
    on<ProfileEventInitialize>(_onInitialize);
    on<ProfileEventLogout>(_onLogout);
    on<SelectBirthdayEvent>(_onSelectBirthday);
    on<SelectGenderEvent>(_onSelectGender);
    on<SelectAvatarImageEvent>(_onSelectAvatarImage);
    on<ValidateChanged>(_onValidateChanged);
    on<ProfileEventWithdraw>(_onWithdraw);
    on<ProfileRequestEvent>(_onChangedProfileRequest);
    on<DownloadQRCodeEvent>(_onDownloadQRCode);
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

  FutureOr<void> _onSelectGender(
    SelectGenderEvent event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(genderMessage: event.gender));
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
      if (profile.wallet?.model?.toEntity() != null) {
        _eventBus.emitFhWalletUpdate(profile.wallet!.model!.toEntity());
      }
      QRCodeEntity qrCode = await fetchQRCode.exec();
      event.onProfileSuccess?.call(profile.isTechnicianOff);
      emit(state.copyWith(
        profile: profile,
        qrCode: qrCode,
        isInitialLoading: false,
        birthday:
            (profile.birth != null) ? DateTime.tryParse(profile.birth!) : null,
        genderMessage: profile.gender,
      ));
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
      await clearDeviceId.exec();
      storageRepository.clear();
      LogUtils.d('AFTER CLEAR: accessToken=${storageRepository.getAccessToken()} '
          'refreshToken=${storageRepository.getRefreshToken()} '
          'profileId=${storageRepository.getProfileId()} '
          'role=${storageRepository.getProfileRole()} '
          'locale=${storageRepository.getLocale()} '
          'numOfJobs=${storageRepository.getNumOfJobs()} '
          'isTechOff=${storageRepository.getIsTechnicianOff()}');
      // await Future.delayed(const Duration(seconds: 3));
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
        phoneMessage: event.phoneMessage,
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
    String? phone = event.phone;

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
          phone: phone,
        ));
        UserModel profile = await fettchChangeProfile.exec();
        emit(state.copyWith(
          profile: profile,
          isLoading: false,
          birthday: (profile.birth != null)
              ? DateTime.tryParse(profile.birth!)
              : null,
          genderMessage: profile.gender,
        ));
        event.onSuccess?.call();
      } catch (e) {
        LogUtils.e("Update::: ${e.toString()}");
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

  FutureOr<void> _onDownloadQRCode(
    DownloadQRCodeEvent event,
    Emitter<ProfileState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.loading());
      await downloadQRCode.exec();
      emit(state.unloading());
      event.onDownloadSuccess?.call();
    } on Exception catch (e) {
      event.onDownloadFailure?.call();
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
