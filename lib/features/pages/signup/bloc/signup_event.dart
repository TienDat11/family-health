part of 'signup_bloc.dart';

sealed class SignUpEvent extends BaseEvent {}

class ValidateChanged extends SignUpEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? nationMessage;
  final String? emailMessage;
  final String? passwordMessage;
  final String? confirmPasswordMessage;
  final String? referralMessage;

  final String? fullName;
  final String? phone;
  final String? nation;
  final String? email;
  final String? password;
  final String? confirmPassword;
  final String? referral;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.nationMessage,
    this.emailMessage,
    this.passwordMessage,
    this.confirmPasswordMessage,
    this.referralMessage,
    this.fullName,
    this.phone,
    this.nation,
    this.email,
    this.password,
    this.confirmPassword,
    this.referral,
  });
}

class RegisterRequestEvent extends SignUpEvent {
  final String fullName;
  final String phoneNumber;
  final String nation;
  final String? email;
  final String password;
  final String? referral;
  final UserType userType;
  final VoidCallback? onSignUpSuccess;
  final VoidCallback? onSignUpFailure;

  RegisterRequestEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.nation,
    required this.userType,
    this.email,
    required this.password,
    this.referral,
    this.onSignUpSuccess,
    this.onSignUpFailure,
  });
}
