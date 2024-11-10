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

class ChangePasswrordRequest extends ResetPasswordEvent {
  final String? email;
  final String? newPassword;
  final VoidCallback? onChangePasswordSuccess;
  final VoidCallback? onChangePasswordFailure;

  ChangePasswrordRequest({
    this.email,
    this.newPassword,
    this.onChangePasswordSuccess,
    this.onChangePasswordFailure,
  });
}
