import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'signin_event.dart';
part 'signin_state.dart';

class SignInBloc extends BaseBloc<SignInEvent, SignInState> {
  final LoginUseCase loginUseCase;

  SignInBloc({
    required this.loginUseCase,
  }) : super(SignInState.initialize()) {
    on<LoginRequestEvent>(_onLoginRequest);
    on<ValidateChanged>(_onValidateChanged);
    on<FailureLoginEvent>(_onSignInFailure);
  }

  FutureOr<void> _onSignInFailure(
    FailureLoginEvent event,
    Emitter<SignInState> emit,
  ) {
    emit(
      state.copyWith(errorMessage: event.errorMessage),
    );
  }

  FutureOr<void> _onValidateChanged(
    ValidateChanged event,
    Emitter<SignInState> emit,
  ) {
    emit(
      state.copyWith(
        usernameMessage: event.usernameMessage,
        passwordMessage: event.passwordMessage,
        errorMessage: Constants.kEmpty,
      ),
    );
  }

  FutureOr<void> _onLoginRequest(
    LoginRequestEvent event,
    Emitter<SignInState> emit,
  ) async {
    LogUtils.methodIn();
    String username = event.username;
    String password = event.password;
    if (username.isValidPhoneNumber && password.isValidPassword) {
      try {
        emit(state.loading());
        loginUseCase.setParams(UserCredentials(
          username: username,
          password: password,
        ));
        await loginUseCase.exec();
        event.onSignInSuccess?.call();
      } on Exception catch (_) {
        event.onSignInFailure?.call();
      } finally {
        emit(state.unloading());
      }
    }
  }
}
