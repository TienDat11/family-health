import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/user_credentials.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/string_utils.dart';

part 'signin_event.dart';
part 'signin_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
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
        isEmailValid: event.isUsernameValid,
        isPasswordValid: event.isPasswordValid,
        errorMessage: Constants.kEmpty,
      ),
    );
  }

  FutureOr<void> _onLoginRequest(
    LoginRequestEvent event,
    Emitter<SignInState> emit,
  ) {
    String email = event.email;
    String password = event.password;
    if (email.isValidEmail && password.isValidPassword) {
      loginUseCase.setParams(UserCredentials(email: email, password: password));
      loginUseCase.exec();
    }
  }
}
