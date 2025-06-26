part of 'technician_sign_up_bloc.dart';

sealed class TechnicianSignUpEvent extends BaseEvent {}

class SelectProfileImageEvent extends TechnicianSignUpEvent {
  final List<XFile> files;
  SelectProfileImageEvent({required this.files});
}

class SelectCCCDImageEvent extends TechnicianSignUpEvent {
  final XFile? front;
  final XFile? back;
  SelectCCCDImageEvent({
    this.front,
    this.back,
  });
}

class SelectBirthdayEvent extends TechnicianSignUpEvent {
  final DateTime? birthday;
  SelectBirthdayEvent({required this.birthday});
}

class SelectProvinceEvent extends TechnicianSignUpEvent {
  final String province;
  SelectProvinceEvent({required this.province});
}

class SelectDistrictEvent extends TechnicianSignUpEvent {
  final String district;
  SelectDistrictEvent({required this.district});
}

class SelectWardEvent extends TechnicianSignUpEvent {
  final String ward;
  SelectWardEvent({required this.ward});
}

class ValidateChanged extends TechnicianSignUpEvent {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? yearMessage;
  final String? genderMessage;
  final String? emailMessage;
  final String? describeYourselfMessage;
  final String? specificAddressMessage;
  final String? referralMessage;
  final String? passwordMessage;
  final String? confirmPasswordMessage;

  final String? fullName;
  final String? phone;
  final String? email;
  final String? specificAddress;
  final String? password;
  final String? confirmPassword;
  final String? referral;
  final String? gender;

  ValidateChanged({
    this.fullNameMessage,
    this.phoneMessage,
    this.yearMessage,
    this.genderMessage,
    this.emailMessage,
    this.describeYourselfMessage,
    this.specificAddressMessage,
    this.referralMessage,
    this.passwordMessage,
    this.confirmPasswordMessage,
    this.fullName,
    this.phone,
    this.email,
    this.specificAddress,
    this.password,
    this.confirmPassword,
    this.referral,
    this.gender,
  });
}

class TechnicianRegisterRequestEvent extends TechnicianSignUpEvent {
  final String fullName;
  final String phoneNumber;
  final String birth;
  final String gender;
  final String email;
  final String? describeYourself;
  final String city;
  final String district;
  final String ward;
  final String specificAddress;
  final String? referral;
  final String password;
  final XFile frontCCCD;
  final XFile backCCCD;
  final List<XFile> profileImages;
  final Function(String)? onSignUpSuccess;
  final VoidCallback? onSignUpFailure;

  TechnicianRegisterRequestEvent({
    required this.fullName,
    required this.phoneNumber,
    required this.birth,
    required this.gender,
    required this.email,
    this.describeYourself,
    required this.city,
    required this.district,
    required this.ward,
    required this.specificAddress,
    this.referral,
    required this.password,
    required this.frontCCCD,
    required this.backCCCD,
    required this.profileImages,
    this.onSignUpSuccess,
    this.onSignUpFailure,
  });
}
