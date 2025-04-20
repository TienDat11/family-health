import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/register_credentials.dart';
import 'package:glasses/data/requests/technician_register_credentials.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:image_picker/image_picker.dart';

part 'technician_sign_up_event.dart';
part 'technician_sign_up_state.dart';

class TechnicianSignUpBloc
    extends BaseBloc<TechnicianSignUpEvent, TechnicianSignUpState> {
  final RegisterTechnicianUseCase registerUseCase;
  final UploadTechnicianPhotosUseCase uploadPhotosUseCase;

  TechnicianSignUpBloc({
    required this.registerUseCase,
    required this.uploadPhotosUseCase,
  }) : super(TechnicianSignUpState.initialize()) {
    on<SelectCCCDImageEvent>(_onSelectCCCDImage);
    on<SelectProfileImageEvent>(_onSelectProfileImages);
    on<ValidateChanged>(_onValidateChanged);
    on<SelectBirthdayEvent>(_onSelectBirthday);
    on<SelectDistrictEvent>(_onSelectDistrict);
    on<SelectProvinceEvent>(_onSelectProvince);
    on<SelectWardEvent>(_onSelectWard);
    on<TechnicianRegisterRequestEvent>(_onTechnicianRegisterRequest);
  }

  FutureOr<void> _onSelectCCCDImage(
    SelectCCCDImageEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(
        backCccdImage: event.back,
        frontCccdImage: event.front,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectProfileImages(
    SelectProfileImageEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(
        profileImages: event.files,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(
        fullNameMessage: event.fullNameMessage,
        phoneMessage: event.phoneMessage,
        genderMessage: event.genderMessage,
        emailMessage: event.emailMessage,
        streetMessage: event.specificAddressMessage,
        passwordMessage: event.passwordMessage,
        confirmPasswordMessage: event.confirmPasswordMessage,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectProvince(
    SelectProvinceEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(province: event.province));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectDistrict(
    SelectDistrictEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(district: event.district));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectBirthday(
    SelectBirthdayEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(birthday: event.birthday));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectWard(
    SelectWardEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(ward: event.ward));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onTechnicianRegisterRequest(
    TechnicianRegisterRequestEvent event,
    Emitter<TechnicianSignUpState> emit,
  ) async {
    LogUtils.methodIn();
    String fullName = event.fullName;
    String phoneNumber = event.phoneNumber;
    String birth = event.birth;
    String gender = event.gender;
    String email = event.email;
    String? describeYourself = event.describeYourself;
    String city = event.city;
    String district = event.district;
    String ward = event.ward;
    String street = event.specificAddress;
    String password = event.password;
    String? referral = event.referral;
    if (phoneNumber.isValidPhoneNumber && password.isValidPassword) {
      try {
        emit(state.copyWith(isLoading: true));
        registerUseCase.setParams(TechnicianRegisterCredentials(
          fullName: fullName,
          phoneNumber: phoneNumber,
          birth: birth,
          gender: gender,
          email: email,
          description: describeYourself,
          province: city,
          district: district,
          ward: ward,
          address: street,
          password: password,
          referral: referral,
        ));
        final result = await registerUseCase.exec();

        // upload image
        uploadPhotosUseCase.setParams(UploadPhotosParams(
          id: result.data!.id,
          type: TechnicianImageType.anhCaNhan,
          files: state.profileImages,
        ));
        await uploadPhotosUseCase.exec();

        // upload cccd image
        uploadPhotosUseCase.setParams(UploadPhotosParams(
          id: result.data!.id,
          type: TechnicianImageType.anhCccd,
          files: state.cccdImages,
        ));
        await uploadPhotosUseCase.exec();
        event.onSignUpSuccess?.call(result.data!.id);
      } on Exception catch (e) {
        LogUtils.e(e.toString());
        event.onSignUpFailure?.call();
      } finally {
        emit(state.copyWith(isLoading: false));
      }
    }
  }
}
