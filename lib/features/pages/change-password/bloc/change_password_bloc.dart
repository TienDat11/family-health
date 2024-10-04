import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'change_password_event.dart';
part 'change_password_state.dart';

class ChangePasswordBloc
    extends BaseBloc<ChangePasswordEvent, ChangePasswordState> {
  final ChangePasswordUseCase changePasswordUseCase;

  ChangePasswordBloc({
    required this.changePasswordUseCase,
  }) : super(ChangePasswordState.initialize()) {
    on<ValidateChanged>(_onValidateChanged);
    on<OnChangedPasswordRequest>(_onChangedPasswordRequest);
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<ChangePasswordState> emit,
  ) {
    emit(state.copyWith(
      passwordMessage: event.passwordMessage,
      newPasswordMessage: event.newPasswordMessage,
      confirmPasswordMessage: event.confirmPasswordMessage,
    ));
  }

  FutureOr<void> _onChangedPasswordRequest(
    OnChangedPasswordRequest event,
    Emitter<ChangePasswordState> emit,
  ) async {
    String password = event.password;
    String newPassword = event.newPassword;

    if (password.isValidPassword && newPassword.isValidPassword) {
      try {
        emit(state.loading());
        changePasswordUseCase.setParams(ChangePasswordParams(
          password: password,
          newPassword: newPassword,
        ));
        await Future.delayed(const Duration(seconds: 3));
        await changePasswordUseCase.exec();
        emit(state.unloading());
        event.onSuccess?.call();
      } catch (e) {
        LogUtils.e("Exception: $e");
        emit(state.unloading());
        event.onFailure?.call();
      }
    }
  }
}
