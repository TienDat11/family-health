part of 'reset_password_bloc.dart';

sealed class ResetPasswordEvent extends BaseEvent {}

class ValidateChanged extends ResetPasswordEvent {
  final String? passwordMessage;
  final String? confirmPasswordMessage;

  ValidateChanged({
    this.passwordMessage,
    this.confirmPasswordMessage,
  });
}
