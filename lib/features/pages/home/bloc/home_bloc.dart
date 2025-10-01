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
import 'package:glasses/services/location_services.dart';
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

  final FetchPaymentAddressUseCase getDefaultAddress;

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

    _favSub = FavoriteEventBus.I.stream.listen((e) {
      add(RefreshFavoritesStatus(type: e.type));
    });
  }

  AddressEntity? _pickDefaultFromList(List<AddressEntity>? list) {
    if (list == null || list.isEmpty) return null;
    final idx = list.lastIndexWhere((e) => e.isDefault);
    return idx >= 0 ? list[idx] : list.last;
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

      final locationService = LocationServices();
      final hasPermission = await locationService.requestLocationPermission();
      if (hasPermission) {
        final gate = await locationService.ensureReady();
        if (gate == LocationGateResult.granted) {
          currentLat = locationService.lastPosition?.latitude;
          currentLon = locationService.lastPosition?.longitude;
        }
      }

      if (!storageRepository.getAccessToken().isNullOrEmpty) {
        profile = await fetchProfile.exec();
        fetchReferralCode.setParams(profile.id);
        accumulate = await fetchReferralCode.exec();

        final addrList = await getDefaultAddress.exec();
        defaultAddress = _pickDefaultFromList(addrList);
        currentAddressText = defaultAddress?.address;

        if ((currentAddressText?.isNotEmpty ?? false)) {
          LogUtils.d('ForwardGeocode:init:addr="$currentAddressText"');
          final geo = await forwardGeocodeAddress.exec(currentAddressText!);
          currentLat = geo?.latitude;
          currentLon = geo?.longitude;
          LogUtils.d('ForwardGeocode:init:lat=$currentLat lon=$currentLon');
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
        final addrList = await getDefaultAddress.exec();
        defaultAddress = _pickDefaultFromList(addrList);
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
      final addrList = await getDefaultAddress.exec();
      final defaultAddress = _pickDefaultFromList(addrList);
      emit(state.copyWith(defaultAddress: defaultAddress));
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

      double? lat = event.lat;
      double? lon = event.lon;

      final oldText = (state.currentAddressText ?? '').trim().toLowerCase();
      final newText = fullText.trim().toLowerCase();
      final addressChanged = newText.isNotEmpty && newText != oldText;
      final nearlySameAsOld = _nearlyEqual(lat, state.currentLat) &&
          _nearlyEqual(lon, state.currentLon);

      LogUtils.d(
          'UpdateAddr:prevText="$oldText" newText="$newText" prevLat=${state.currentLat} prevLon=${state.currentLon} eventLat=$lat eventLon=$lon');

      final shouldForward = (addressChanged && newText.isNotEmpty) ||
          (lat == null || lon == null) ||
          nearlySameAsOld;

      LogUtils.d(
          'ForwardGeocode:shouldForward=$shouldForward [addressChanged=$addressChanged, latNull=${lat == null}, lonNull=${lon == null}, nearlySame=$nearlySameAsOld]');

      if (shouldForward && newText.isNotEmpty) {
        LogUtils.d('ForwardGeocode:update:addr="$fullText"');
        final geo = await forwardGeocodeAddress.exec(fullText);
        lat = geo?.latitude ?? lat;
        lon = geo?.longitude ?? lon;
        LogUtils.d('ForwardGeocode:update:lat=$lat lon=$lon');
      }

      LogUtils.d('FetchTech:update:lat=$lat lon=$lon');
      final technicians = await fetchTechniciansWithDistance.exec(
        currentLat: lat,
        currentLon: lon,
      );

      emit(state.copyWith(
        technicians: technicians,
        currentAddressText: fullText.isEmpty ? null : fullText,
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

  bool _nearlyEqual(double? a, double? b, [double eps = 1e-6]) {
    if (a == null || b == null) return false;
    return (a - b).abs() < eps;
  }

  @override
  Future<void> close() {
    _favSub.cancel();
    return super.close();
  }
}
