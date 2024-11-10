part of 'signin_bloc.dart';

class SignInState extends BaseBlocState {
  final String? usernameMessage;
  final String? passwordMessage;

  SignInState({
    this.usernameMessage,
    this.passwordMessage,
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
  });

  bool get isEnabled {
    return usernameMessage.isNullOrEmpty &&
        passwordMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
  }

  factory SignInState.initialize() {
    return SignInState(
      usernameMessage: Constants.kEmpty,
      passwordMessage: Constants.kEmpty,
      isInitialLoading: true,
      errorMessage: Constants.kEmpty,
      isLoading: false,
    );
  }

  SignInState showInitialLoad() {
    return copyWith(isInitialLoading: true);
  }

  SignInState hideInitialLoad() {
    return copyWith(isInitialLoading: false);
  }

  SignInState loading() {
    return copyWith(isLoading: true);
  }

  SignInState unloading() {
    return copyWith(isLoading: false);
  }

  SignInState copyWith({
    String? usernameMessage,
    String? passwordMessage,
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return SignInState(
      usernameMessage: usernameMessage ?? this.usernameMessage,
      passwordMessage: passwordMessage ?? this.passwordMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
