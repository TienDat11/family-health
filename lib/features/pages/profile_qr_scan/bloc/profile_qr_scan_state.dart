part of 'profile_qr_scan_bloc.dart';

class ProfileQrScanState extends BaseBlocState {
  final UserQrEntity? user;
  ProfileQrScanState({
    this.user,
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
  });

  factory ProfileQrScanState.initialize() {
    return ProfileQrScanState(
      isInitialLoading: false,
      errorMessage: Constants.kEmpty,
      isLoading: false,
    );
  }

  ProfileQrScanState copyWith({
    UserQrEntity? user,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ProfileQrScanState(
      user: user ?? this.user,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
