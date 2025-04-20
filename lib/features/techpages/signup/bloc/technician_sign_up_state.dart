part of 'technician_sign_up_bloc.dart';

class TechnicianSignUpState extends BaseBlocState {
  final String? fullNameMessage;
  final String? phoneMessage;
  final DateTime? birthday;
  final String? genderMessage;
  final String? emailMessage;

  final String? province;
  final String? district;
  final String? ward;
  final String? streetMessage;

  final String? passwordMessage;
  final String? confirmPasswordMessage;

  final List<XFile> profileImages;
  final XFile? frontCccdImage;
  final XFile? backCccdImage;

  List<XFile> get cccdImages {
    List<XFile> results = [];
    if (frontCccdImage != null) {
      results.add(frontCccdImage!);
    }
    if (backCccdImage != null) {
      results.add(backCccdImage!);
    }
    return results;
  }

  TechnicianSignUpState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.fullNameMessage,
    this.phoneMessage,
    this.birthday,
    this.genderMessage,
    this.emailMessage,
    this.province,
    this.district,
    this.ward,
    this.streetMessage,
    this.passwordMessage,
    this.confirmPasswordMessage,
    this.profileImages = const [],
    this.frontCccdImage,
    this.backCccdImage,
  });

  bool get isEnabled {
    return fullNameMessage.isNullOrEmpty &&
        phoneMessage.isNullOrEmpty &&
        (birthday != null) &&
        genderMessage.isNullOrEmpty &&
        emailMessage.isNullOrEmpty &&
        !province.isNullOrEmpty &&
        !district.isNullOrEmpty &&
        !ward.isNullOrEmpty &&
        streetMessage.isNullOrEmpty &&
        passwordMessage.isNullOrEmpty &&
        confirmPasswordMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
  }

  factory TechnicianSignUpState.initialize() {
    return TechnicianSignUpState(isInitialLoading: false);
  }

  TechnicianSignUpState hideInitialLoading() {
    return copyWith(isInitialLoading: false);
  }

  TechnicianSignUpState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    String? fullNameMessage,
    String? passwordMessage,
    DateTime? birthday,
    String? confirmPasswordMessage,
    String? streetMessage,
    String? ward,
    String? district,
    String? province,
    String? emailMessage,
    String? genderMessage,
    String? yearMessage,
    String? phoneMessage,
    List<XFile>? profileImages,
    XFile? frontCccdImage,
    XFile? backCccdImage,
  }) {
    return TechnicianSignUpState(
      fullNameMessage: fullNameMessage ?? this.fullNameMessage,
      phoneMessage: phoneMessage ?? this.phoneMessage,
      birthday: birthday ?? this.birthday,
      genderMessage: genderMessage ?? this.genderMessage,
      emailMessage: emailMessage ?? this.emailMessage,
      province: province ?? this.province,
      district: district ?? this.district,
      ward: ward ?? this.ward,
      streetMessage: streetMessage ?? this.streetMessage,
      passwordMessage: passwordMessage ?? this.passwordMessage,
      confirmPasswordMessage:
          confirmPasswordMessage ?? this.confirmPasswordMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      profileImages: profileImages ?? this.profileImages,
      backCccdImage: backCccdImage ?? this.backCccdImage,
      frontCccdImage: frontCccdImage ?? this.frontCccdImage,
    );
  }
}
