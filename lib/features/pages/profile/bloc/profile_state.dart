part of 'profile_bloc.dart';

class ProfileState extends BaseBlocState {
  final UserModel? profile;
  final String? fullNameMessage;
  final String? emailMessage;
  final DateTime? birthday;
  final String? genderMessage;
  final String? phoneMessage;

  ProfileState({
    this.fullNameMessage,
    this.emailMessage,
    this.phoneMessage,
    this.birthday,
    this.genderMessage,
    this.profile,
    super.errorMessage,
    super.isLoading,
    super.isInitialLoading,
  });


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

  ProfileState copyWith({
    UserModel? profile,
    String? fullNameMessage,
    String? emailMessage,
    // String? phoneMessage,
    String? genderMessage,
    DateTime? birthday,
    String? errorMessage,
    bool? isLoading,
    bool? isInitialLoading,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      fullNameMessage: fullNameMessage ?? this.fullNameMessage,
      // phoneMessage: phoneMessage ?? this.phoneMessage,
      emailMessage: emailMessage ?? this.emailMessage,
      birthday: birthday ?? this.birthday,
      genderMessage: genderMessage ?? this.genderMessage,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
    );
  }
}
