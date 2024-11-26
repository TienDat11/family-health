import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:image_picker/image_picker.dart';

part 'technician_sign_up_event.dart';
part 'technician_sign_up_state.dart';

class TechnicianSignUpBloc
    extends BaseBloc<TechnicianSignUpEvent, TechnicianSignUpState> {
  final GetTechnicianListUseCase fetchTechnicians;

  TechnicianSignUpBloc({
    required this.fetchTechnicians,
  }) : super(TechnicianSignUpState.initialize()) {
    on<SelectCCCDImageEvent>(_onSelectCCCDImage);
    on<SelectProfileImageEvent>(_onSelectProfileImages);
    on<ValidateChanged>(_onValidateChanged);
    on<SelectBirthdayEvent>(_onSelectBirthday);
    on<SelectDistrictEvent>(_onSelectDistrict);
    on<SelectProvinceEvent>(_onSelectProvince);
    on<SelectWardEvent>(_onSelectWard);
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
}
