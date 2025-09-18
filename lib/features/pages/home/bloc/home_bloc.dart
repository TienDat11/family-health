import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/banner_entity.dart';
import 'package:glasses/domain/entities/combo_list_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/service_list_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/domain/utils/package_utils.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:geolocator/geolocator.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  final FetchAllBannerUseCase fetchAllBanners;
  final ProfileGetUseCase fetchProfile;
  final FetchServiceListUseCase fetchPackages;
  final FetchComboListUseCase fetchCombos;
  final GetTechnicianListWithDistanceUseCase fetchTechniciansWithDistance;
  final GetReferralCodeUseCase fetchReferralCode;
  final StorageRepository storageRepository;

  final StatelessCheckFavouritePackageUseCase statelessCheckFavouritePackageUseCase;
  final StatelessCheckFavouriteTechnicianUseCase statelessCheckFavouriteTechnicianUseCase;

  final GetDefaultAddressUseCase getDefaultAddress;

  final FetchFavouriteUserUseCase fetchFavouriteUserUseCase;
  final FetchFavouriteTechnicianUseCase fetchFavouriteTechnicianUseCase;

  late final StreamSubscription _favSub;

  HomeBloc({
    required this.fetchAllBanners,
    required this.fetchProfile,
    required this.fetchPackages,
    required this.fetchCombos,
    required this.fetchTechniciansWithDistance,
    required this.fetchReferralCode,
    required this.storageRepository,
    required this.statelessCheckFavouritePackageUseCase,
    required this.statelessCheckFavouriteTechnicianUseCase,
    required this.getDefaultAddress,
    required this.fetchFavouriteUserUseCase,
    required this.fetchFavouriteTechnicianUseCase,
  }) : super(InitialState()) {
    on<OnInitialize>(_onInitialize);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<CheckPackagesFavoriteStatus>(_onCheckPackagesFavoriteStatus);
    on<CheckTechniciansFavoriteStatus>(_onCheckTechniciansFavoriteStatus);
    on<FetchDefaultAddressEvent>(_onFetchDefaultAddress);

    on<RefreshFavoritesStatus>(_onRefreshFavoritesStatus);

    _favSub = FavoriteEventBus.I.stream.listen((e) {
      add(RefreshFavoritesStatus(type: e.type));
    });
  }

  Future<void> _onInitialize(
      OnInitialize event,
      Emitter<HomeState> emit,
      ) async {
    try {
      fetchPackages.setParams(ServiceParams(page: 1, limited: 5));
      fetchCombos.setParams(ServiceParams(page: 1, limited: 3));

      UserModel? profile;
      AccumulateEntity? accumulate;
      List<BannerEntity> banners = [];
      List<ExpertiseTechnicianDistanceEntity> technicians = [];
      List<ServiceListEntity> packages = [];
      List<ComboListEntity> combos = [];
      AddressEntity? defaultAddress;

      double? currentLat;
      double? currentLon;
      final locationService = LocationServices();
      final hasPermission = await locationService.requestLocationPermission();
      if (hasPermission) {
        final position = await Geolocator.getCurrentPosition();
        currentLat = position.latitude;
        currentLon = position.longitude;
      }

      if (!storageRepository.getAccessToken().isNullOrEmpty) {
        profile = await fetchProfile.exec();
        fetchReferralCode.setParams(profile.id);
        accumulate = await fetchReferralCode.exec();
        technicians = await fetchTechniciansWithDistance.exec(
          currentLat: currentLat,
          currentLon: currentLon,
        );
        defaultAddress = await getDefaultAddress.exec();
      }

      banners = await fetchAllBanners.exec();
      final packageResponse = await fetchPackages.exec();
      packages = packageResponse.items.map((e) => e.toListEntity()).toList();

      final comboResponse = await fetchCombos.exec();
      combos = comboResponse.items.map((e) => e.toListEntity()).toList();

      final parsedRows = PackageUtils.parseServiceRowList(entities: packages);
      emit(state.copyWith(
        banners: banners,
        packages: parsedRows,
        combos: combos,
        profile: profile,
        accumulate: accumulate,
        technicians: technicians,
        defaultAddress: defaultAddress,
        isInitialLoading: false,
      ));

      final allPackageIds = parsedRows
          .expand((row) => [row.first.id, if (row.second != null) row.second!.id])
          .toSet()
          .toList();
      add(CheckPackagesFavoriteStatus(allPackageIds));

      final allTechnicianIds = technicians.map((e) => e.id).toSet().toList();
      add(CheckTechniciansFavoriteStatus(allTechnicianIds));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
  }

  Future<void> _onUpdateProfile(
      UpdateProfileEvent event,
      Emitter<HomeState> emit,
      ) async {
    try {
      emit(state.copyWith(isInitialLoading: true));
      UserModel? profile;
      AddressEntity? defaultAddress;
      if (!storageRepository.getAccessToken().isNullOrEmpty) {
        profile = await fetchProfile.exec();
        defaultAddress = await getDefaultAddress.exec();
      }
      emit(state.copyWith(
        profile: profile,
        defaultAddress: defaultAddress,
        isInitialLoading: false,
      ));
    } on Exception catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
  }

  Future<void> _onCheckPackagesFavoriteStatus(
      CheckPackagesFavoriteStatus event,
      Emitter<HomeState> emit,
      ) async {
    try {
      final ids = event.packageIds;
      final results = await Future.wait(ids.map((id) async {
        final res = await statelessCheckFavouritePackageUseCase.exec(id);
        return MapEntry(id, res.isFavourite == true);
      }));
      final Map<String, bool> statusMap = Map.fromEntries(results);
      emit(state.copyWith(packageFavoriteStatus: statusMap));
    } catch (e) {
      LogUtils.e('CheckPackagesFavoriteStatus error: $e');
    }
  }

  Future<void> _onCheckTechniciansFavoriteStatus(
      CheckTechniciansFavoriteStatus event,
      Emitter<HomeState> emit,
      ) async {
    try {
      final ids = event.technicianIds;
      final results = await Future.wait(ids.map((id) async {
        final res = await statelessCheckFavouriteTechnicianUseCase.exec(id);
        return MapEntry(id, res.isFavourite == true);
      }));
      final Map<String, bool> statusMap = Map.fromEntries(results);
      emit(state.copyWith(technicianFavoriteStatus: statusMap));
    } catch (e) {
      LogUtils.e('CheckTechniciansFavoriteStatus error: $e');
    }
  }

  Future<void> _onFetchDefaultAddress(
      FetchDefaultAddressEvent event,
      Emitter<HomeState> emit,
      ) async {
    try {
      final defaultAddress = await getDefaultAddress.exec();
      emit(state.copyWith(defaultAddress: defaultAddress));
    } catch (e) {
      LogUtils.e('FetchDefaultAddressEvent error: $e');
    }
  }

  Future<void> _onRefreshFavoritesStatus(
      RefreshFavoritesStatus event,
      Emitter<HomeState> emit,
      ) async {
    final visibleServiceIds = state.packages
        .expand((row) => [row.first.id, if (row.second != null) row.second!.id])
        .whereType<String>()
        .toSet();

    final visibleTechIds = state.technicians.map((e) => e.id).toSet();

    if (event.type == null || event.type == FavouriteType.singlePackage) {
      try {
        final favServices = await fetchFavouriteUserUseCase.exec();
        final favServiceIdSet = favServices
            .where((f) => f.isFavourite && f.service?.id != null)
            .map((f) => f.service!.id)
            .toSet();

        final newMap = {
          for (final id in visibleServiceIds) id: favServiceIdSet.contains(id),
        };
        emit(state.copyWith(packageFavoriteStatus: newMap));
      } catch (e) {
        LogUtils.e('Refresh service favourites error: $e');
      }
    }

    if (event.type == null || event.type == FavouriteType.technician) {
      try {
        final favTechs = await fetchFavouriteTechnicianUseCase.exec();
        final favTechIdSet = favTechs
            .where((f) => f.isFavourite && f.expertiseTechnicianId?.id != null)
            .map((f) => f.expertiseTechnicianId!.id)
            .toSet();

        final newMap = {
          for (final id in visibleTechIds) id: favTechIdSet.contains(id),
        };
        emit(state.copyWith(technicianFavoriteStatus: newMap));
      } catch (e) {
        LogUtils.e('Refresh technician favourites error: $e');
      }
    }

  }

  @override
  Future<void> close() {
    _favSub.cancel();
    return super.close();
  }
}
