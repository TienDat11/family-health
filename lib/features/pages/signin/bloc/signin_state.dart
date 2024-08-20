part of 'signin_bloc.dart';

class SignInState extends BaseBlocState {
  final String? emailMessage;
  final String? passwordMessage;

  SignInState({
    this.emailMessage,
    this.passwordMessage,
    super.isInitialLoading,
    super.errorMessage,
  });

  bool get isEnabled {
    return emailMessage.isNullOrEmpty &&
        passwordMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
  }

  factory SignInState.initialize() {
    return SignInState(
      emailMessage: Constants.kEmpty,
      passwordMessage: Constants.kEmpty,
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
    String? emailMessage,
    String? passwordMessage,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return SignInState(
      emailMessage: emailMessage ?? this.emailMessage,
      passwordMessage: passwordMessage ?? this.passwordMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
