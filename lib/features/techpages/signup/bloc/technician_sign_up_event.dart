part of 'technician_sign_up_bloc.dart';

sealed class TechnicianSignUpEvent extends BaseEvent {}

class ValidateChanged extends TechnicianSignUpEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? yearMessage;
  final String? genderMessage;
  final String? emailMessage;
  final String? describeYourselfMessage;
  final String? cityMessage;
  final String? districtMessage;
  final String? wardMessage;
  final String? specificAddressMessage;
  final String? referralMessage;
  final String? passwordMessage;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.yearMessage,
    this.genderMessage,
    this.emailMessage,
    this.describeYourselfMessage,
    this.cityMessage,
    this.districtMessage,
    this.wardMessage,
    this.specificAddressMessage,
    this.referralMessage,
    this.passwordMessage,
  });
}

class RegisterRequestEvent extends TechnicianSignUpEvent {
  final String fullName;
  final String phoneNumber;
  final String year;
  final String? gender;
  final String email;
  final String? describeYourself;
  final String? city;
  final String? district;
  final String? ward;
  final String? specificAddress;
  final String? referral;
  final String? password;
  // final VoidCallback? onSignUpSuccess;
  // final VoidCallback? onSignUpFailure;

  RegisterRequestEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.year,
    this.gender,
    required this.email,
    this.describeYourself,
    this.city,
    this.district,
    this.ward,
    this.specificAddress,
    this.referral,
    this.password,
    // this.onSignUpSuccess,
    // this.onSignUpFailure,
  });
}
