part of 'technician_sign_up_bloc.dart';

class TechnicianSignUpState extends BaseBlocState {
  final List<TechnicianEntity> technicians;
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
  final String? confirmPasswordMessage;

  TechnicianSignUpState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
    this.technicians = const [],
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
    this.confirmPasswordMessage,
  });

  bool get isEnabled {
    return fullNameMessage.isNullOrEmpty &&
        phoneMessage.isNullOrEmpty &&
        yearMessage.isNullOrEmpty &&
        genderMessage.isNullOrEmpty &&
        emailMessage.isNullOrEmpty &&
        describeYourselfMessage.isNullOrEmpty &&
        cityMessage.isNullOrEmpty &&
        districtMessage.isNullOrEmpty &&
        wardMessage.isNullOrEmpty &&
        specificAddressMessage.isNullOrEmpty &&
        referralMessage.isNullOrEmpty &&
        passwordMessage.isNullOrEmpty &&
        confirmPasswordMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
  }

  factory TechnicianSignUpState.initialize() {
    return TechnicianSignUpState(isInitialLoading: true);
  }

  TechnicianSignUpState hideInitialLoading() {
    return copyWith(isInitialLoading: false);
  }

  TechnicianSignUpState copyWith({
    List<TechnicianEntity>? technicians,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TechnicianSignUpState(
      technicians: technicians ?? this.technicians,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
