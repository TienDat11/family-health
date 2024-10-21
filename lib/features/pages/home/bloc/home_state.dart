part of 'home_bloc.dart';

class HomeState extends BaseBlocState {
  final List<BannerEntity> banners;
  final List<ServiceListRowEntity> packages;
  final UserModel? profile;

  HomeState({
    required this.banners,
    this.profile,
    super.isInitialLoading,
    super.errorMessage,
    required this.packages,
  });

  HomeState copyWith({
    List<BannerEntity>? banners,
    List<ServiceListRowEntity>? packages,
    UserModel? profile,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return HomeState(
      banners: banners ?? this.banners,
      packages: packages ?? this.packages,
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
          packages: [],
          profile: null,
          isInitialLoading: true,
        );
}
