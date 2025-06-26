part of 'signup_bloc.dart';

class SignUpState extends BaseBlocState {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? nationMessage;
  final String? emailMessage;
  final String? passwordMessage;
  final String? confirmPasswordMessage;
  final String? referralMessage;

  // Thêm các giá trị input
  final String fullName;
  final String phone;
  final String nation;
  final String email;
  final String password;
  final String confirmPassword;
  final String referral;

  SignUpState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.fullNameMessage,
    this.phoneMessage,
    this.nationMessage,
    this.emailMessage,
    this.passwordMessage,
    this.confirmPasswordMessage,
    this.referralMessage,
    this.fullName = '',
    this.phone = '',
    this.nation = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.referral = '',
  });

  bool get isEnabled {
    return fullNameMessage.isNullOrEmpty &&
        phoneMessage.isNullOrEmpty &&
        nationMessage.isNullOrEmpty &&
        emailMessage.isNullOrEmpty &&
        passwordMessage.isNullOrEmpty &&
        confirmPasswordMessage.isNullOrEmpty &&
        referralMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty &&
        fullName.isNotEmpty &&
        phone.isNotEmpty &&
        nation.isNotEmpty &&
        password.isNotEmpty &&
        confirmPassword.isNotEmpty;
  }

  factory SignUpState.initialize() {
    return SignUpState(
      errorMessage: Constants.kEmpty,
      isInitialLoading: false,
      fullNameMessage: Constants.kEmpty,
      phoneMessage: Constants.kEmpty,
      nationMessage: Constants.kEmpty,
      emailMessage: Constants.kEmpty,
      passwordMessage: Constants.kEmpty,
      confirmPasswordMessage: Constants.kEmpty,
      referralMessage: Constants.kEmpty,
      isLoading: false,
      fullName: '',
      phone: '',
      nation: '',
      email: '',
      password: '',
      confirmPassword: '',
      referral: '',
    );
  }

  SignUpState loading() {
    return copyWith(isLoading: true);
  }

  SignUpState unloading() {
    return copyWith(isLoading: false);
  }

  SignUpState copyWith({
    String? fullNameMessage,
    String? phoneMessage,
    String? nationMessage,
    String? emailMessage,
    String? passwordMessage,
    String? confirmPasswordMessage,
    String? referralMessage,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    String? fullName,
    String? phone,
    String? nation,
    String? email,
    String? password,
    String? confirmPassword,
    String? referral,
  }) {
    return SignUpState(
      fullNameMessage: fullNameMessage ?? this.fullNameMessage,
      phoneMessage: phoneMessage ?? this.phoneMessage,
      nationMessage: nationMessage ?? this.nationMessage,
      emailMessage: emailMessage ?? this.emailMessage,
      passwordMessage: passwordMessage ?? this.passwordMessage,
      confirmPasswordMessage:
          confirmPasswordMessage ?? this.confirmPasswordMessage,
      referralMessage: referralMessage ?? this.referralMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      nation: nation ?? this.nation,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      referral: referral ?? this.referral,
    );
  }
}
