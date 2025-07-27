part of 'home_bloc.dart';

class HomeState extends BaseBlocState {
  final List<BannerEntity> banners;
  final List<ServiceListRowEntity> packages;
  final List<ComboListEntity> combos;
  final List<ExpertiseTechnicianDistanceEntity> technicians;
  final UserModel? profile;
  final AccumulateEntity? accumulate;
  final Map<String, bool> packageFavoriteStatus;
  final Map<String, bool> technicianFavoriteStatus;
  final AddressEntity? defaultAddress;

  HomeState({
    required this.banners,
    this.profile,
    this.accumulate,
    super.isInitialLoading,
    super.errorMessage,
    required this.packages,
    required this.combos,
    required this.technicians,
    this.packageFavoriteStatus = const {},
    this.technicianFavoriteStatus = const {},
    this.defaultAddress,
  });

  HomeState copyWith({
    List<BannerEntity>? banners,
    List<ServiceListRowEntity>? packages,
    List<ComboListEntity>? combos,
    List<ExpertiseTechnicianDistanceEntity>? technicians,
    UserModel? profile,
    AccumulateEntity? accumulate,
    bool? isInitialLoading,
    String? errorMessage,
    Map<String, bool>? packageFavoriteStatus,
    Map<String, bool>? technicianFavoriteStatus,
    AddressEntity? defaultAddress,
  }) {
    return HomeState(
      banners: banners ?? this.banners,
      packages: packages ?? this.packages,
      combos: combos ?? this.combos,
      technicians: technicians ?? this.technicians,
      profile: profile ?? this.profile,
      accumulate: accumulate ?? this.accumulate,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      packageFavoriteStatus: packageFavoriteStatus ?? this.packageFavoriteStatus,
      technicianFavoriteStatus: technicianFavoriteStatus ?? this.technicianFavoriteStatus,
      defaultAddress: defaultAddress ?? this.defaultAddress,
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
          accumulate: null,
          isInitialLoading: true,
          packageFavoriteStatus: const {},
          technicianFavoriteStatus: const {},
          defaultAddress: null,
        );
}
