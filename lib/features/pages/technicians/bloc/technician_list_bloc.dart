import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/expertise_technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:geolocator/geolocator.dart';

part 'technician_list_event.dart';
part 'technician_list_state.dart';

class ExpertiseTechnicianListBloc extends BaseBloc<ExpertiseTechnicianListEvent,
    ExpertiseTechnicianListState> {
  final GetTechnicianListWithDistanceUseCase fetchExpertiseTechnicians;

  ExpertiseTechnicianListBloc({
    required this.fetchExpertiseTechnicians,
  }) : super(ExpertiseTechnicianListState.initial()) {
    on<InitialExpertiseTechnicianListEvent>(_onInitialExpertiseList);
    on<RefreshExpertiseTechnicianListEvent>(_onRefreshExpertiseList);
    on<TabChangedEvent>(_onTabChanged);
    on<SearchExpertiseTechnicianEvent>(_onSearchExpertiseList);
  }

  FutureOr<void> _onInitialExpertiseList(
    InitialExpertiseTechnicianListEvent event,
    Emitter<ExpertiseTechnicianListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      double? currentLat;
      double? currentLon;
      final locationService = LocationServices();
      final hasPermission = await locationService.requestLocationPermission();
      if (hasPermission) {
        final position = await Geolocator.getCurrentPosition();
        currentLat = position.latitude;
        currentLon = position.longitude;
      }
      final technicians = await fetchExpertiseTechnicians.exec(
        currentLat: currentLat,
        currentLon: currentLon,
      );
      final address = locationService.getAddress();
      LogUtils.e("address::: $address");
      emit(state.copyWith(
        isInitialLoading: false,
        technicians: technicians,
        address: address,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onRefreshExpertiseList(
    RefreshExpertiseTechnicianListEvent event,
    Emitter<ExpertiseTechnicianListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      double? currentLat;
      double? currentLon;
      final locationService = LocationServices();
      final hasPermission = await locationService.requestLocationPermission();
      if (hasPermission) {
        final position = await Geolocator.getCurrentPosition();
        currentLat = position.latitude;
        currentLon = position.longitude;
      }
      final technicians = await fetchExpertiseTechnicians.exec(
        currentLat: currentLat,
        currentLon: currentLon,
      );
      emit(state.copyWith(technicians: technicians));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onTabChanged(
    TabChangedEvent event,
    Emitter<ExpertiseTechnicianListState> emit,
  ) {
    emit(state.copyWith(tabSelected: event.newValue, search: null));
  }

  FutureOr<void> _onSearchExpertiseList(
    SearchExpertiseTechnicianEvent event,
    Emitter<ExpertiseTechnicianListState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true, search: event.search));

      double? currentLat;
      double? currentLon;
      final locationService = LocationServices();
      final hasPermission = await locationService.requestLocationPermission();
      if (hasPermission) {
        final position = await Geolocator.getCurrentPosition();
        currentLat = position.latitude;
        currentLon = position.longitude;
      }

      final technicians = await fetchExpertiseTechnicians.exec(
        currentLat: currentLat,
        currentLon: currentLon,
        search: event.search,
      );

      emit(state.copyWith(technicians: technicians));
    } catch (e) {
      LogUtils.e(e.toString());
    } finally {
      emit(state.copyWith(isLoading: false));
      LogUtils.methodOut();
    }
  }
}
