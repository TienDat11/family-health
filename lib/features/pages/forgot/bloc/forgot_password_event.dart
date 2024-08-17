part of 'forgot_password_bloc.dart';

sealed class ForgotPasswordEvent {}

class PhoneChanged extends ForgotPasswordEvent {
  final bool isEnabled;
  final String phoneNumber;

  PhoneChanged({required this.isEnabled, required this.phoneNumber});
}

class PhoneSubmitted extends ForgotPasswordEvent {}
