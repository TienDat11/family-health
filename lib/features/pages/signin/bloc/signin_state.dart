part of 'signin_bloc.dart';

class SignInState extends BaseBlocState {
  final bool isEmailValid;
  final bool isPasswordValid;

  SignInState({
    required this.isEmailValid,
    required this.isPasswordValid,
    super.isInitialLoading,
    super.errorMessage,
  });

  bool get isEnabled {
    return isEmailValid && isPasswordValid && errorMessage.isNullOrEmpty;
  }

  factory SignInState.initialize() {
    return SignInState(
      isEmailValid: false,
      isPasswordValid: false,
      isInitialLoading: true,
      errorMessage: Constants.kEmpty,
    );
  }

  SignInState load() {
    return copyWith(isInitialLoading: true);
  }

  SignInState unload() {
    return copyWith(isInitialLoading: false);
  }

  SignInState copyWith({
    bool? isEmailValid,
    bool? isPasswordValid,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return SignInState(
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
