part of 'signup_bloc.dart';

sealed class SignUpEvent {}

class ValidateChanged extends SignUpEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? emailMessage;
  final String? passwordMessage;
  final String? confirmPasswordMessage;
  final String? referralMessage;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.emailMessage,
    this.passwordMessage,
    this.confirmPasswordMessage,
    this.referralMessage,
  });
}
