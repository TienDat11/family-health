import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/register_credentials.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'signup_event.dart';
part 'signup_state.dart';

class SignUpBloc extends BaseBloc<SignUpEvent, SignUpState> {
  final RegisterUseCase registerUseCase;

  SignUpBloc({
    required this.registerUseCase,
  }) : super(SignUpState.initialize()) {
    on<ValidateChanged>(_onValidateChanged);
    on<RegisterRequestEvent>(_onRegisterRequest);
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<SignUpState> emit,
  ) {
    emit(state.copyWith(
      fullNameMessage: event.fullNameMessage,
      passwordMessage: event.passwordMessage,
      nationMessage: event.nationMessage,
      phoneMessage: event.phoneMessage,
      emailMessage: event.emailMessage,
      confirmPasswordMessage: event.confirmPasswordMessage,
      referralMessage: event.referralMessage,
      fullName: event.fullName ?? state.fullName,
      phone: event.phone ?? state.phone,
      nation: event.nation ?? state.nation,
      email: event.email ?? state.email,
      password: event.password ?? state.password,
      confirmPassword: event.confirmPassword ?? state.confirmPassword,
      referral: event.referral ?? state.referral,
    ));
  }

  FutureOr<void> _onRegisterRequest(
    RegisterRequestEvent event,
    Emitter<SignUpState> emit,
  ) async {
    LogUtils.methodIn();
    String fullName = event.fullName;
    String phoneNumber = event.phoneNumber;
    String nation = event.nation;
    String? email = event.email;
    String password = event.password;
    String? referral = event.referral;
    if (phoneNumber.isValidPhoneNumber && password.isValidPassword) {
      try {
        emit(state.loading());
        registerUseCase.setParams(RegisterCredentials(
          fullName: fullName,
          phoneNumber: phoneNumber,
          nation: nation,
          email: email,
          password: password,
          referral: referral,
          userType: event.userType,
        ));
        await registerUseCase.exec();
        event.onSignUpSuccess?.call();
      } on Exception catch (e) {
        LogUtils.e(e.toString());
        event.onSignUpFailure?.call();
      } finally {
        emit(state.unloading());
      }
    }
  }
}
