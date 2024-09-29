part of 'signin_bloc.dart';

sealed class SignInEvent extends BaseEvent {}

class ValidateChanged extends SignInEvent {
  final String? usernameMessage;
  final String? passwordMessage;
  ValidateChanged({
    this.usernameMessage,
    this.passwordMessage,
  });
}

class LoginRequestEvent extends SignInEvent {
  final String username;
  final String password;
  final VoidCallback? onSignInSuccess;
  final VoidCallback? onSignInFailure;

  LoginRequestEvent({
    required this.username,
    required this.password,
    this.onSignInSuccess,
    this.onSignInFailure,
  });
}

class FailureLoginEvent extends SignInEvent {
  final String errorMessage;
  FailureLoginEvent({required this.errorMessage});
}
