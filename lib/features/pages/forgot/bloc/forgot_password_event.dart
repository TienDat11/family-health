part of 'forgot_password_bloc.dart';

sealed class ForgotPasswordEvent {}

class PhoneChanged extends ForgotPasswordEvent {
  final String? phoneMessage;

  PhoneChanged({required this.phoneMessage});
}

class PhoneSubmitted extends ForgotPasswordEvent {}
