part of 'home_bloc.dart';

class HomeState extends BaseBlocState {
  final List<BannerEntity> banners;
  final List<ServiceListRowEntity> packages;
  final List<ComboListEntity> combos;
  final List<TechnicianEntity> technicians;
  final UserModel? profile;

  HomeState({
    required this.banners,
    this.profile,
    super.isInitialLoading,
    super.errorMessage,
    required this.packages,
    required this.combos,
    required this.technicians,
  });

  HomeState copyWith({
    List<BannerEntity>? banners,
    List<ServiceListRowEntity>? packages,
    List<ComboListEntity>? combos,
    List<TechnicianEntity>? technicians,
    UserModel? profile,
    bool? isInitialLoading,
    String? errorMessage,
  }) {
    return HomeState(
      banners: banners ?? this.banners,
      packages: packages ?? this.packages,
      combos: combos ?? this.combos,
      technicians: technicians ?? this.technicians,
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
          combos: [],
          packages: [],
          technicians: [],
          profile: null,
          isInitialLoading: true,
        );
}
