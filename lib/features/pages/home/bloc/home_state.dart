part of 'home_bloc.dart';

class HomeState extends BaseBlocState {
  final List<BannerEntity> banners;
  final UserModel? profile;

  HomeState({
    required this.banners,
    this.profile,
    super.isInitialLoading,
    super.errorMessage,
  });

  HomeState copyWith({
    List<BannerEntity>? banners,
    UserModel? profile,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return HomeState(
      banners: banners ?? this.banners,
      profile: profile ?? this.profile,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class InitialState extends HomeState {
  InitialState()
      : super(
          banners: [],
          profile: null,
          isInitialLoading: true,
        );
}
