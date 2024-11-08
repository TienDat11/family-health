part of 'forgot_password_bloc.dart';

sealed class ForgotPasswordEvent extends BaseEvent {}

class PhoneChanged extends ForgotPasswordEvent {
  final String? phoneMessage;

  PhoneChanged({required this.phoneMessage});
}

class PhoneSubmitted extends ForgotPasswordEvent {}

class EmailSubmitted extends ForgotPasswordEvent {
  final String? email;
  final VoidCallback? onForgotPassSuccess;
  final VoidCallback? onForgotPassFailure;

  EmailSubmitted({
    required this.email,
    this.onForgotPassSuccess,
    this.onForgotPassFailure,
  });
}

class EmailNotFoundEvent extends ForgotPasswordEvent {
  final String? errorMessage;

  EmailNotFoundEvent({
    required this.errorMessage,
  });
}
