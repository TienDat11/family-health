part of 'forgot_password_bloc.dart';

class ForgotPasswordState extends BaseBlocState {
  final String? phoneMessage;
  ForgotPasswordState({
    this.phoneMessage,
    super.errorMessage,
    super.isInitialLoading,
    super.isLoading,
  });

  bool get isEnabled {
    return phoneMessage.isNullOrEmpty && errorMessage.isNullOrEmpty;
  }

  factory ForgotPasswordState.initialize() {
    return ForgotPasswordState(
      phoneMessage: null,
      isLoading: false,
      isInitialLoading: false,
      errorMessage: Constants.kEmpty,
    );
  }

  ForgotPasswordState loading() {
    return copyWith(isLoading: true);
  }

  ForgotPasswordState unload() {
    return copyWith(isLoading: false);
  }

  ForgotPasswordState copyWith({
    String? phoneMessage,
    String? phoneNumber,
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return ForgotPasswordState(
      phoneMessage: phoneMessage ?? this.phoneMessage,
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
