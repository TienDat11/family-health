part of 'enter_otp_bloc.dart';

class EnterOtpState extends BaseBlocState {
  final String otpCode;
  final bool isEnabled;
  final bool isLoading;

  EnterOtpState({
    required this.isEnabled,
    required this.otpCode,
    required this.isLoading,
    super.isInitialLoading,
    super.errorMessage,
  });

  factory EnterOtpState.initialize() {
    return EnterOtpState(
      isEnabled: false,
      otpCode: Constants.kEmpty,
      isLoading: false,
      isInitialLoading: true,
      errorMessage: Constants.kEmpty,
    );
  }

  EnterOtpState load() {
    return copyWith(isLoading: true);
  }

  EnterOtpState unload() {
    return copyWith(isLoading: false);
  }

  EnterOtpState copyWith({
    bool? isEnabled,
    String? otpCode,
    bool? isLoading,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return EnterOtpState(
      isEnabled: isEnabled ?? this.isEnabled,
      isLoading: isLoading ?? this.isLoading,
      otpCode: otpCode ?? this.otpCode,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
