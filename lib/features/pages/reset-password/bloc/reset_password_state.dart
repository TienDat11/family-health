part of 'reset_password_bloc.dart';

class ResetPasswordState extends BaseBlocState {
  final String? passwordMessage;
  final String? confirmPasswordMessage;

  ResetPasswordState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.passwordMessage,
    this.confirmPasswordMessage,
  });

  bool get isEnabled {
    return passwordMessage.isNullOrEmpty &&
        confirmPasswordMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
  }

  factory ResetPasswordState.initialize() {
    return ResetPasswordState(
      errorMessage: null,
      isInitialLoading: false,
      passwordMessage: Constants.kEmpty,
      confirmPasswordMessage: Constants.kEmpty,
      isLoading: false,
    );
  }

  ResetPasswordState load() {
    return copyWith(isLoading: true);
  }

  ResetPasswordState unload() {
    return copyWith(isLoading: false);
  }

  ResetPasswordState copyWith({
    String? passwordMessage,
    String? confirmPasswordMessage,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ResetPasswordState(
      passwordMessage: passwordMessage ?? this.passwordMessage,
      confirmPasswordMessage:
          confirmPasswordMessage ?? this.confirmPasswordMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
