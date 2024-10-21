part of 'change_password_bloc.dart';

sealed class ChangePasswordEvent extends BaseEvent {}

class ValidateChanged extends ChangePasswordEvent {
  final String? passwordMessage;
  final String? newPasswordMessage;
  final String? confirmPasswordMessage;

  ValidateChanged({
    this.passwordMessage,
    this.newPasswordMessage,
    this.confirmPasswordMessage,
  });
}

class OnChangedPasswordRequest extends ChangePasswordEvent {
  final String password;
  final String newPassword;
  final VoidCallback? onSuccess;
  final VoidCallback? onFailure;

  OnChangedPasswordRequest({
    required this.password,
    required this.newPassword,
    this.onSuccess,
    this.onFailure,
  });
}
