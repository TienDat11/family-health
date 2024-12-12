part of 'enter_otp_bloc.dart';

sealed class EnterOtpEvent extends BaseEvent {}

class OtpChanged extends EnterOtpEvent {
  final bool isEnabled;
  final String code;

  OtpChanged({required this.isEnabled, required this.code});
}

class ResendOtpEvent extends EnterOtpEvent {
  final String? phoneNumber;
  final String? email;

  ResendOtpEvent({
    this.phoneNumber,
    this.email,
  });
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

class EnterOtpRegisterRequest extends EnterOtpEvent {
  final String? otp;
  final String? email;
  final VoidCallback? onCheckOtpSuccess;
  final VoidCallback? onCheckOtpFailure;

  EnterOtpRegisterRequest({
    this.otp,
    this.email,
    this.onCheckOtpSuccess,
    this.onCheckOtpFailure,
  });
}

class EnterOtpTechnicianRequest extends EnterOtpEvent {
  final String? otp;
  final String? email;
  final String? phoneNumber;
  final VoidCallback? onCheckOtpSuccess;
  final VoidCallback? onCheckOtpFailure;

  EnterOtpTechnicianRequest({
    this.otp,
    this.phoneNumber,
    this.email,
    this.onCheckOtpSuccess,
    this.onCheckOtpFailure,
  });
}
