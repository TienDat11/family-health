part of 'enter_otp_bloc.dart';

sealed class EnterOtpEvent extends BaseEvent {}

class OtpChanged extends EnterOtpEvent {
  final bool isEnabled;
  final String code;

  OtpChanged({required this.isEnabled, required this.code});
}

class EnterOtpForgotRequest extends EnterOtpEvent {
  final String? otp;
  final String? email;
  final VoidCallback? onCheckOtpSuccess;
  final VoidCallback? onCheckOtpFailure;

  EnterOtpForgotRequest({
    this.otp,
    this.email,
    this.onCheckOtpSuccess,
    this.onCheckOtpFailure,
  });
}
