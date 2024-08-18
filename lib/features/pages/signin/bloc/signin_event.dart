part of 'signin_bloc.dart';

sealed class SignInEvent {}

class ValidateChanged extends SignInEvent {
  final bool? isUsernameValid;
  final bool? isPasswordValid;
  ValidateChanged({
    this.isPasswordValid,
    this.isUsernameValid,
  });
}

class LoginRequestEvent extends SignInEvent {
  final String email;
  final String password;
  LoginRequestEvent({
    required this.email,
    required this.password,
  });
}

class FailureLoginEvent extends SignInEvent {
  final String errorMessage;
  FailureLoginEvent({required this.errorMessage});
}
