part of 'signup_bloc.dart';

class SignUpState extends BaseBlocState {
  final String? fullNameMessage;
  final String? phoneMessage;
  final String? nationMessage;
  final String? emailMessage;
  final String? passwordMessage;
  final String? confirmPasswordMessage;
  final String? referralMessage;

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
  });

  bool get isEnabled {
    return fullNameMessage.isNullOrEmpty &&
        phoneMessage.isNullOrEmpty &&
        nationMessage.isNullOrEmpty &&
        emailMessage.isNullOrEmpty &&
        passwordMessage.isNullOrEmpty &&
        confirmPasswordMessage.isNullOrEmpty &&
        referralMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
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
    );
  }
}
