part of 'change_password_bloc.dart';

class ChangePasswordState extends BaseBlocState {
  final String? passwordMessage;
  final String? newPasswordMessage;
  final String? confirmPasswordMessage;

  ChangePasswordState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.passwordMessage,
    this.newPasswordMessage,
    this.confirmPasswordMessage,
  });

  bool get isEnabled {
    return passwordMessage.isNullOrEmpty &&
        confirmPasswordMessage.isNullOrEmpty &&
        errorMessage.isNullOrEmpty;
  }

  factory ChangePasswordState.initialize() {
    return ChangePasswordState(
      errorMessage: null,
      isInitialLoading: false,
      passwordMessage: Constants.kEmpty,
      newPasswordMessage: Constants.kEmpty,
      confirmPasswordMessage: Constants.kEmpty,
      isLoading: false,
    );
  }

  ChangePasswordState loading() {
    return copyWith(isLoading: true);
  }

  ChangePasswordState unloading() {
    return copyWith(isLoading: false);
  }

  ChangePasswordState copyWith({
    String? passwordMessage,
    String? newPasswordMessage,
    String? confirmPasswordMessage,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ChangePasswordState(
      passwordMessage: passwordMessage ?? this.passwordMessage,
      newPasswordMessage: newPasswordMessage ?? this.newPasswordMessage,
      confirmPasswordMessage:
          confirmPasswordMessage ?? this.confirmPasswordMessage,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
