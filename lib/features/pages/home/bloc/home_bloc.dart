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
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';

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
  final StatelessCheckFavouritePackageUseCase
      statelessCheckFavouritePackageUseCase;
  final StatelessCheckFavouriteTechnicianUseCase
      statelessCheckFavouriteTechnicianUseCase;
  final GetDefaultAddressUseCase getDefaultAddress;
  final FetchFavouriteUserUseCase fetchFavouriteUserUseCase;
  final FetchFavouriteTechnicianUseCase fetchFavouriteTechnicianUseCase;
  final ForwardGeocodeAddressUseCase forwardGeocodeAddress;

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
    required this.forwardGeocodeAddress,
  }) : super(InitialState()) {
    on<OnInitialize>(_onInitialize);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<CheckPackagesFavoriteStatus>(_onCheckPackagesFavoriteStatus);
    on<CheckTechniciansFavoriteStatus>(_onCheckTechniciansFavoriteStatus);
    on<FetchDefaultAddressEvent>(_onFetchDefaultAddress);
    on<RefreshFavoritesStatus>(_onRefreshFavoritesStatus);
    on<UpdateCurrentAddressEvent>(_onUpdateCurrentAddress);
    on<HomeHardResetEvent>((event, emit) {
      emit(InitialState());
    });
    _favSub = FavoriteEventBus.I.stream.listen((e) {
      add(RefreshFavoritesStatus(type: e.type));
    });
  }

  bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat == 0 || lon == 0) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  Future<void> _onInitialize(
      OnInitialize event, Emitter<HomeState> emit) async {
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
      String? currentAddressText;

      if (!storageRepository.getAccessToken().isNullOrEmpty) {
        profile = await fetchProfile.exec();
        fetchReferralCode.setParams(profile.id);
        accumulate = await fetchReferralCode.exec();

        defaultAddress = await getDefaultAddress.exec();

        if (_isValidCoord(
            defaultAddress?.latitude, defaultAddress?.longitude)) {
          currentLat = defaultAddress!.latitude;
          currentLon = defaultAddress.longitude;
          currentAddressText = defaultAddress.address;
          LogUtils.d('Init: use BE coords lat=$currentLat lon=$currentLon');
        } else {
          currentAddressText = defaultAddress?.address;
          if ((currentAddressText?.isNotEmpty ?? false)) {
            try {
              LogUtils.d('ForwardGeocode:init:addr="$currentAddressText"');
              final geo = await forwardGeocodeAddress.exec(currentAddressText!);
              if (_isValidCoord(geo?.latitude, geo?.longitude)) {
                currentLat = geo!.latitude;
                currentLon = geo.longitude;
                LogUtils.d(
                    'ForwardGeocode:init:lat=$currentLat lon=$currentLon');
              }
            } catch (e) {
              LogUtils.e('ForwardGeocode:init failed: $e');
            }
          }
        }

        LogUtils.d('FetchTech:init:lat=$currentLat lon=$currentLon');
        technicians = await fetchTechniciansWithDistance.exec(
          currentLat: currentLat,
          currentLon: currentLon,
        );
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
        currentAddressText: currentAddressText,
        currentLat: currentLat,
        currentLon: currentLon,
        isInitialLoading: false,
      ));

      final allPackageIds = parsedRows
          .expand(
              (row) => [row.first.id, if (row.second != null) row.second!.id])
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
      UpdateProfileEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(isInitialLoading: true));
      UserModel? profile;
      AddressEntity? defaultAddress;
      if (!storageRepository.getAccessToken().isNullOrEmpty) {
        profile = await fetchProfile.exec();
        defaultAddress = await getDefaultAddress.exec();
        if (_isValidCoord(
            defaultAddress?.latitude, defaultAddress?.longitude)) {
          emit(state.copyWith(
            profile: profile,
            defaultAddress: defaultAddress,
            currentLat: defaultAddress!.latitude,
            currentLon: defaultAddress.longitude,
            currentAddressText: defaultAddress.address,
            isInitialLoading: false,
          ));
          return;
        }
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
      CheckPackagesFavoriteStatus event, Emitter<HomeState> emit) async {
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
      CheckTechniciansFavoriteStatus event, Emitter<HomeState> emit) async {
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
      FetchDefaultAddressEvent event, Emitter<HomeState> emit) async {
    try {
      final defaultAddress = await getDefaultAddress.exec();

      double? lat = state.currentLat;
      double? lon = state.currentLon;
      String? text = state.currentAddressText;

      if (!_isValidCoord(lat, lon) &&
          _isValidCoord(defaultAddress?.latitude, defaultAddress?.longitude)) {
        lat = defaultAddress!.latitude;
        lon = defaultAddress.longitude;
        text = defaultAddress.address ?? text;
        LogUtils.d('FetchDefaultAddress: apply BE coords lat=$lat lon=$lon');
      }

      emit(state.copyWith(
        defaultAddress: defaultAddress,
        currentLat: lat,
        currentLon: lon,
        currentAddressText: text,
      ));
    } catch (e) {
      LogUtils.e('FetchDefaultAddressEvent error: $e');
    }
  }

  Future<void> _onRefreshFavoritesStatus(
      RefreshFavoritesStatus event, Emitter<HomeState> emit) async {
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
          for (final id in visibleServiceIds) id: favServiceIdSet.contains(id)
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
          for (final id in visibleTechIds) id: favTechIdSet.contains(id)
        };
        emit(state.copyWith(technicianFavoriteStatus: newMap));
      } catch (e) {
        LogUtils.e('Refresh technician favourites error: $e');
      }
    }
  }

  Future<void> _onUpdateCurrentAddress(
      UpdateCurrentAddressEvent event, Emitter<HomeState> emit) async {
    try {
      emit(state.copyWith(isInitialLoading: true));

      final parts = <String>[];
      if ((event.street ?? '').trim().isNotEmpty)
        parts.add((event.street ?? '').trim());
      if ((event.ward ?? '').trim().isNotEmpty)
        parts.add((event.ward ?? '').trim());
      if ((event.district ?? '').trim().isNotEmpty)
        parts.add((event.district ?? '').trim());
      if ((event.province ?? '').trim().isNotEmpty)
        parts.add((event.province ?? '').trim());
      final fullText =
          parts.isEmpty ? (event.fullAddressText ?? '') : parts.join(', ');

      double? lat = event.lat ?? state.currentLat;
      double? lon = event.lon ?? state.currentLon;

      final newText = fullText.trim();
      final needForward = !_isValidCoord(lat, lon) && newText.isNotEmpty;

      if (needForward) {
        try {
          LogUtils.d('ForwardGeocode:update:addr="$newText"');
          final geo = await forwardGeocodeAddress.exec(newText);
          if (_isValidCoord(geo?.latitude, geo?.longitude)) {
            lat = geo!.latitude;
            lon = geo.longitude;
            LogUtils.d('ForwardGeocode:update:lat=$lat lon=$lon');
          }
        } catch (e) {
          LogUtils.e('ForwardGeocode:update failed: $e');
        }
      }

      LogUtils.d('FetchTech:update:lat=$lat lon=$lon');
      final technicians = await fetchTechniciansWithDistance.exec(
        currentLat: lat,
        currentLon: lon,
      );

      emit(state.copyWith(
        technicians: technicians,
        currentAddressText: newText.isEmpty ? null : newText,
        currentLat: lat,
        currentLon: lon,
        currentProvince: event.province,
        currentDistrict: event.district,
        currentWard: event.ward,
        currentStreet: event.street,
        isInitialLoading: false,
      ));

      final allTechIds = technicians.map((e) => e.id).toSet().toList();
      add(CheckTechniciansFavoriteStatus(allTechIds));
    } catch (e) {
      LogUtils.e('UpdateCurrentAddressEvent error: $e');
      emit(state.copyWith(isInitialLoading: false));
    }
  }

  @override
  Future<void> close() {
    _favSub.cancel();
    return super.close();
  }
}
