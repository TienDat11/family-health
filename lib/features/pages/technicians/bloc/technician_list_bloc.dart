import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:geolocator/geolocator.dart';

part 'technician_list_event.dart';
part 'technician_list_state.dart';

class ExpertiseTechnicianListBloc extends BaseBloc<ExpertiseTechnicianListEvent, ExpertiseTechnicianListState> {
  final GetTechnicianListWithDistanceUseCase fetchExpertiseTechnicians;
  final FetchFavouriteTechnicianUseCase fetchFavouriteTechnicianUseCase;

  late final StreamSubscription _favSub;

  ExpertiseTechnicianListBloc({
    required this.fetchExpertiseTechnicians,
    required this.fetchFavouriteTechnicianUseCase,
  }) : super(ExpertiseTechnicianListState.initial()) {
    on<InitialExpertiseTechnicianListEvent>(_onInitialExpertiseList);
    on<RefreshExpertiseTechnicianListEvent>(_onRefreshExpertiseList);
    on<TabChangedEvent>(_onTabChanged);
    on<SearchExpertiseTechnicianEvent>(_onSearchExpertiseList);
    on<RefreshTechnicianFavoritesScreenEvent>(_onRefreshTechnicianFavoritesScreen);

    _favSub = FavoriteEventBus.I.stream.listen((_) {
      add(RefreshTechnicianFavoritesScreenEvent());
    });
  }

  Future<(double?, double?)> _getCurrentLatLon({double? preferLat, double? preferLon}) async {
    if (preferLat != null && preferLon != null) {
      return (preferLat, preferLon);
    }
    double? currentLat;
    double? currentLon;
    final locationService = LocationServices();
    final hasPermission = await locationService.requestLocationPermission();
    if (hasPermission) {
      final position = await Geolocator.getCurrentPosition();
      currentLat = position.latitude;
      currentLon = position.longitude;
    }
    return (currentLat, currentLon);
  }

  Set<String> _buildFavouriteIdSet(List<FavouriteEntity> favourites) {
    final ids = favourites
        .where((f) => f.isFavourite && f.expertiseTechnicianId != null)
        .map((f) => f.expertiseTechnicianId!.id)
        .where((id) => id.isNotEmpty)
        .toSet();
    LogUtils.d("Favourite expertise IDs => $ids");
    return ids;
  }

  Future<({
  List<ExpertiseTechnicianDistanceEntity> technicians,
  Set<String> favouriteExpertiseIds,
  String? address,
  })> _loadData({
    String? search,
    double? preferLat,
    double? preferLon,
    String? preferAddress,
  }) async {
    LogUtils.methodIn();
    try {
      final (lat, lon) = await _getCurrentLatLon(preferLat: preferLat, preferLon: preferLon);

      String? address = preferAddress;
      if ((address == null || address.isEmpty)) {
        final locationService = LocationServices();
        address = locationService.getAddress();
      }

      final technicians = await fetchExpertiseTechnicians.exec(
        currentLat: lat,
        currentLon: lon,
        search: (search?.isEmpty ?? true) ? null : search,
      );

      List<FavouriteEntity> favourites = [];
      try {
        favourites = await fetchFavouriteTechnicianUseCase.exec();
      } catch (e) {
        LogUtils.e("fetchFavouriteTechnicianUseCase error: $e");
      }
      final favIds = _buildFavouriteIdSet(favourites);

      return (technicians: technicians, favouriteExpertiseIds: favIds, address: address);
    } finally {
      LogUtils.methodOut();
    }
  }

  FutureOr<void> _onInitialExpertiseList(
      InitialExpertiseTechnicianListEvent event,
      Emitter<ExpertiseTechnicianListState> emit,
      ) async {
    LogUtils.methodIn();
    try {
      final data = await _loadData(
        preferLat: event.initialLat,
        preferLon: event.initialLon,
        preferAddress: event.initialAddress,
      );
      emit(state.copyWith(
        isInitialLoading: false,
        technicians: data.technicians,
        favouriteExpertiseIds: data.favouriteExpertiseIds,
        address: data.address,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onRefreshExpertiseList(
      RefreshExpertiseTechnicianListEvent event,
      Emitter<ExpertiseTechnicianListState> emit,
      ) async {
    LogUtils.methodIn();
    try {
      final data = await _loadData(search: state.search);
      emit(state.copyWith(
        technicians: data.technicians,
        favouriteExpertiseIds: data.favouriteExpertiseIds,
        address: data.address ?? state.address,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onTabChanged(
      TabChangedEvent event,
      Emitter<ExpertiseTechnicianListState> emit,
      ) {
    emit(state.copyWith(tabSelected: event.newValue));
  }

  FutureOr<void> _onSearchExpertiseList(
      SearchExpertiseTechnicianEvent event,
      Emitter<ExpertiseTechnicianListState> emit,
      ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true, search: event.search));
      final data = await _loadData(search: event.search);
      emit(state.copyWith(
        technicians: data.technicians,
        favouriteExpertiseIds: data.favouriteExpertiseIds,
        address: data.address ?? state.address,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isLoading: false));
      LogUtils.methodOut();
    }
  }

  FutureOr<void> _onRefreshTechnicianFavoritesScreen(
      RefreshTechnicianFavoritesScreenEvent event,
      Emitter<ExpertiseTechnicianListState> emit,
      ) async {
    try {
      final favourites = await fetchFavouriteTechnicianUseCase.exec();
      final favIds = _buildFavouriteIdSet(favourites);
      emit(state.copyWith(favouriteExpertiseIds: favIds));
    } catch (e) {
      LogUtils.e("refresh fav only error: $e");
    }
  }

  @override
  Future<void> close() {
    _favSub.cancel();
    return super.close();
  }
}
