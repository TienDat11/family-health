part of 'splash_bloc.dart';

class SplashState extends BaseBlocState {
  SplashState({
    super.isInitialLoading,
    super.errorMessage,
    super.isLoading,
  });

  SplashState copyWith({
    bool? isInitialLoading,
    String? errorMessage,
    bool? isLoading,
  }) {
    return SplashState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  factory SplashState.initial() {
    return SplashState(
      isInitialLoading: true,
      isLoading: false,
      errorMessage: null,
    );
  }
}
