part of 'profile_bloc.dart';

class ProfileState extends BaseBlocState {
  final UserModel? profile;

  ProfileState({
    this.profile,
    super.errorMessage,
    super.isLoading,
    super.isInitialLoading,
  });

  ProfileState copyWith({
    UserModel? profile,
    String? errorMessage,
    bool? isLoading,
    bool? isInitialLoading,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
    );
  }

  factory ProfileState.initialize() {
    return ProfileState(
      isInitialLoading: true,
      errorMessage: Constants.kEmpty,
      isLoading: false,
      profile: null,
    );
  }

  ProfileState loading() {
    LogUtils.d("loading");
    return copyWith(isLoading: true);
  }

  ProfileState unloading() {
    return copyWith(isLoading: false);
  }
}
