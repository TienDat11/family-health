import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/reset_password_credentials.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'reset_password_event.dart';
part 'reset_password_state.dart';

class ResetPasswordBloc
    extends BaseBloc<ResetPasswordEvent, ResetPasswordState> {
  final ResetPasswordUsecase resetPasswordUseCase;

  ResetPasswordBloc({required this.resetPasswordUseCase})
      : super(ResetPasswordState.initialize()) {
    on<ValidateChanged>(_onValidateChanged);
    on<ChangePasswrordRequest>(_onChangePasswordSubmitted);
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<ResetPasswordState> emit,
  ) {
    emit(state.copyWith(
      passwordMessage: event.passwordMessage,
      confirmPasswordMessage: event.confirmPasswordMessage,
    ));
  }

  FutureOr<void> _onChangePasswordSubmitted(
    ChangePasswrordRequest event,
    Emitter<ResetPasswordState> emit,
  ) async {
    String? email = event.email;
    String? password = event.newPassword;

    if (email.isValidEmail && password.isValidPassword) {
      try {
        emit(state.load());
        resetPasswordUseCase.setParams(
            ResetPasswordCredentials(email: email, password: password));
        await resetPasswordUseCase.exec();
        event.onChangePasswordSuccess?.call();
      } on Exception catch (_) {
        event.onChangePasswordFailure?.call();
      } finally {
        emit(state.unload());
      }
    }
  }
}
