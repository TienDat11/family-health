part of 'forgot_password_bloc.dart';

class ForgotPasswordState extends BaseBlocState {
  final bool isLoading;
  final bool isEnabled;
  final String phoneNumber;

  ForgotPasswordState({
    required this.isLoading,
    required this.isEnabled,
    required this.phoneNumber,
    super.errorMessage,
    super.isInitialLoading,
  });

  factory ForgotPasswordState.initialize() {
    return ForgotPasswordState(
      isLoading: false,
      isEnabled: false,
      phoneNumber: Constants.kEmpty,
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
    bool? isLoading,
    bool? isEnabled,
    String? phoneNumber,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return ForgotPasswordState(
      isLoading: isLoading ?? this.isLoading,
      isEnabled: isEnabled ?? this.isEnabled,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
