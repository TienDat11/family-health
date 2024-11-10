import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/forgot_password_credentials.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';

class ForgotPasswordBloc
    extends BaseBloc<ForgotPasswordEvent, ForgotPasswordState> {
  final ForgotPassUseCase forgotPassUseCase;

  ForgotPasswordBloc({required this.forgotPassUseCase})
      : super(ForgotPasswordState.initialize()) {
    on<PhoneChanged>(_onPhoneChanged);
    on<PhoneSubmitted>(_onPhoneSubmitted);
    on<EmailSubmitted>(_onEmailSubmitted);
    on<EmailNotFoundEvent>(_onEmailNotFound);
  }

  FutureOr<void> _onEmailNotFound(
    EmailNotFoundEvent event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(
      state.copyWith(errorMessage: event.errorMessage),
    );
  }

  FutureOr<void> _onPhoneChanged(
    PhoneChanged event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(state.copyWith(
      phoneMessage: event.phoneMessage,
      errorMessage: Constants.kEmpty,
    ));
  }

  FutureOr<void> _onPhoneSubmitted(
    PhoneSubmitted event,
    Emitter<ForgotPasswordState> emit,
  ) {
    emit(state.loading());
    emit(state.unload());
  }

  FutureOr<void> _onEmailSubmitted(
    EmailSubmitted event,
    Emitter<ForgotPasswordState> emit,
  ) async {
    String? email = event.email;

    if (email.isValidEmail) {
      try {
        emit(state.loading());
        forgotPassUseCase.setParams(ForgotPasswordCredentials(email: email));
        await forgotPassUseCase.exec();
        event.onForgotPassSuccess?.call();
      } on Exception catch (_) {
        event.onForgotPassFailure?.call();
      } finally {
        emit(state.unload());
      }
    }
  }
}
