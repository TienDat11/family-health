import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/models/fh_wallet_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/technician_order_list_params.dart';
import 'package:glasses/data/requests/technician_toggle_receive_tour_request.dart';
import 'package:glasses/data/requests/update_location_technician_params.dart';
import 'package:glasses/data/responses/technician_order_list_result.dart';
import 'package:glasses/domain/entities/accumulate_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/technician_toggle_receive_tour_usecase.dart';
import 'package:glasses/domain/usecases/update_location_technician_usecase.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_home_event.dart';
part 'technician_home_state.dart';

class TechnicianHomeBloc
    extends BaseBloc<TechnicianHomeEvent, TechnicianHomeState> {
  final EventBus _eventBus = EventBus();
  final ProfileGetUseCase fetchProfile;
  final FetchTechnicianOrdersPagedUseCase fetchOrdersPaged;
  final GetReferralCodeUseCase fetchReferralCode;
  final TechnicianToggleReceiveTourUseCase toggleReceiveTour;
  final UpdateLocationTechnicianUseCase updateLocation;
  final StorageRepository storage;

  TechnicianHomeBloc({
    required this.fetchProfile,
    required this.fetchOrdersPaged,
    required this.fetchReferralCode,
    required this.toggleReceiveTour,
    required this.updateLocation,
    required this.storage,
  }) : super(TechnicianHomeState.initialize()) {
    on<InitialTechnicianHomeEvent>(_onInitialTechnicianHome);
    on<TechnicianToggleReceiveTourEvent>(_onToggleReceiveTour);
    on<TechnicianUpdateLocationEvent>(_onUpdateLocation);
    on<_ClearToastEvent>((e, emit) => emit(state.copyWith(toast: null)));
  }

  FutureOr<void> _onInitialTechnicianHome(
    InitialTechnicianHomeEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    try {
      LogUtils.methodIn();

      final localOn = !storage.getIsTechnicianOff();
      emit(state.copyWith(isReceiveTourOn: localOn));

      final profile = await fetchProfile.exec();
      AccumulateEntity? accumulate;
      if (profile.wallet?.model?.toEntity() != null) {
        _eventBus.emitFhWalletUpdate(profile.wallet!.model!.toEntity());
      }

      if (profile.id.isNotEmpty) {
        fetchReferralCode.setParams(profile.id);
        accumulate = await fetchReferralCode.exec();
      }

      List<TechnicianOrderEntity> orders = const [];
      if (profile.id.isNotEmpty) {
        final params = TechnicianOrderListParams(
          technicianId: profile.id,
          status: OrderStatus.ordered,
          offset: 0,
          limit: Constants.kSinglePackageLimit,
          search: null,
          anchor: null,
          seenIds: const <String>{},
          fillTarget: Constants.kSinglePackageLimit,
          maxExtraLoops: 1,
        );
        fetchOrdersPaged.setParams(params);
        final TechnicianOrderListResult res = await fetchOrdersPaged.exec();
        orders = res.items;
      }

      final serverOn = !(profile.isTechnicianOff);

      emit(state.copyWith(
        profile: profile,
        orders: orders,
        accumulate: accumulate,
        isReceiveTourOn: serverOn,
        isInitialLoading: false,
      ));

      LogUtils.methodOut();
    } catch (e) {
      LogUtils.e(e.toString());
    }
  }

  FutureOr<void> _onToggleReceiveTour(
    TechnicianToggleReceiveTourEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    if (state.isReceiveTourUpdating) return;

    emit(state.copyWith(isReceiveTourUpdating: true, errorMessage: null));

    Position? pos;

    if (event.enable) {
      final gate = await LocationServices().ensureReady();
      if (gate != LocationGateResult.granted) {
        await LocationServices().openLocationSettings();
        emit(state.copyWith(isReceiveTourUpdating: false));
        add(_ClearToastEvent());
        return;
      }
      pos = LocationServices().lastPosition;
      if (pos == null) {
        await LocationServices().getCurrentLocation();
        pos = LocationServices().lastPosition;
        if (pos == null) {
          await LocationServices().openLocationSettings();
          emit(state.copyWith(isReceiveTourUpdating: false));
          add(_ClearToastEvent());
          return;
        }
      }
    }

    try {
      final isOff = !event.enable;
      await toggleReceiveTour
          .exec(TechnicianToggleReceiveTourRequest(isTechnicianOff: isOff));
      storage.setIsTechnicianOff(isOff);

      emit(state.copyWith(
        isReceiveTourOn: event.enable,
        isReceiveTourUpdating: false,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(
        isReceiveTourUpdating: false,
        toast: 'Không thể cập nhật trạng thái. Vui lòng thử lại.',
      ));
      add(_ClearToastEvent());
      return;
    }

    if (event.enable && pos != null) {
      final techId = state.profile?.id ?? storage.getProfileId() ?? '';
      final alreadySynced = state.syncedLat != null &&
          state.syncedLon != null &&
          (state.syncedLat! - pos.latitude).abs() < 1e-6 &&
          (state.syncedLon! - pos.longitude).abs() < 1e-6;

      if (techId.isNotEmpty &&
          !alreadySynced &&
          pos.latitude != 0 &&
          pos.longitude != 0) {
        try {
          await updateLocation.exec(UpdateLocationTechnicianParams(
            technicianId: techId,
            latitude: pos.latitude,
            longitude: pos.longitude,
          ));
          emit(state.copyWith(
              syncedLat: pos.latitude, syncedLon: pos.longitude));
        } catch (e) {
          LogUtils.e('updateLocation error: $e');
        }
      }
    }
  }

  FutureOr<void> _onUpdateLocation(
    TechnicianUpdateLocationEvent event,
    Emitter<TechnicianHomeState> emit,
  ) async {
    try {
      Position? pos;
      final gate = await LocationServices().ensureReady();
      if (gate != LocationGateResult.granted) {
        await LocationServices().openLocationSettings();
        emit(state.copyWith(isReceiveTourUpdating: false));
        add(_ClearToastEvent());
        return;
      }

      pos = LocationServices().lastPosition;
      if (pos == null) {
        await LocationServices().getCurrentLocation();
        pos = LocationServices().lastPosition;
        if (pos == null) {
          await LocationServices().openLocationSettings();
          emit(state.copyWith(isReceiveTourUpdating: false));
          add(_ClearToastEvent());
          return;
        }
      }

      final techId = state.profile?.id ?? storage.getProfileId() ?? '';
      final alreadySynced = state.syncedLat != null &&
          state.syncedLon != null &&
          (state.syncedLat! - pos.latitude).abs() < 1e-6 &&
          (state.syncedLon! - pos.longitude).abs() < 1e-6;

      if (techId.isNotEmpty &&
          !alreadySynced &&
          pos.latitude != 0 &&
          pos.longitude != 0) {
        try {
          await updateLocation.exec(UpdateLocationTechnicianParams(
            technicianId: techId,
            latitude: pos.latitude,
            longitude: pos.longitude,
          ));
          emit(state.copyWith(
              syncedLat: pos.latitude, syncedLon: pos.longitude));
        } catch (e) {
          LogUtils.e('updateLocation error: $e');
        }
      }
    } catch (e) {
      LogUtils.e('updateLocation error: $e');
    }
  }
}
