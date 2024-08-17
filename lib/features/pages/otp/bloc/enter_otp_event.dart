part of 'enter_otp_bloc.dart';

sealed class EnterOtpEvent {}

class OtpChanged extends EnterOtpEvent {
  final bool isEnabled;
  final String code;

  OtpChanged({required this.isEnabled, required this.code});
}
