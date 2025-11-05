import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/enums/availability_status.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/payment_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

sealed class CartServiceItemEditEvent extends BaseEvent {}

class OnInitializeEvent extends CartServiceItemEditEvent {
  final String packageServiceId;
  final double? currentLat;
  final double? currentLon;
  final PackageServiceEntity? prebuilt;
  OnInitializeEvent({
    required this.packageServiceId,
    this.currentLat,
    this.currentLon,
    this.prebuilt,
  });
}

class OnCartItemEditEvent extends CartServiceItemEditEvent {
  final List<CartItemOptionEntity>? selectedOptions;
  final Map<String, int>? numOfOptions;
  final Map<String, Map<int, int>>? hourOfOptions;
  final Map<String, Map<int, int>>? minuteOfOptions;
  final Map<String, Map<int, DateTime>>? dateOfOptions;
  final Map<String, bool>? multiTimesOfOptions;
  final Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>?
      techOfOptions;

  OnCartItemEditEvent({
    this.selectedOptions,
    this.numOfOptions,
    this.hourOfOptions,
    this.minuteOfOptions,
    this.dateOfOptions,
    this.multiTimesOfOptions,
    this.techOfOptions,
  });
}

class CartServiceItemClearEvent extends CartServiceItemEditEvent {
  CartServiceItemClearEvent();
}

class UnselectPackageOption extends CartServiceItemEditEvent {
  final PackageServiceOptionEntity option;
  UnselectPackageOption({required this.option});
}

class ToggleMultipleOption extends CartServiceItemEditEvent {
  final CartItemOptionEntity option;
  ToggleMultipleOption({required this.option});
}

class SelectPackageOption extends CartServiceItemEditEvent {
  final PackageServiceOptionEntity option;
  SelectPackageOption({required this.option});
}

class PackageOptionAmountChanged extends CartServiceItemEditEvent {
  final PackageServiceOptionEntity option;
  final int numOfOption;
  PackageOptionAmountChanged({required this.option, required this.numOfOption});
}

class SelectTechnicianEvent extends CartServiceItemEditEvent {
  final CartItemOptionEntity option;
  final int idx;
  final List<ExpertiseTechnicianDistanceEntity> entities;
  SelectTechnicianEvent(
      {required this.option, required this.idx, required this.entities});
}

class ChangeBookingDateEvent extends CartServiceItemEditEvent {
  final CartItemOptionEntity option;
  final int idx;
  final DateTime datetime;
  ChangeBookingDateEvent(
      {required this.datetime, required this.idx, required this.option});
}

class ChangeBookingHourMinuteEvent extends CartServiceItemEditEvent {
  final CartEntity cartEntity;
  final CartItemOptionEntity option;
  final int idx;
  final int hour;
  final int minute;
  String get time =>
      "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";
  ChangeBookingHourMinuteEvent(
      {required this.cartEntity,
      required this.option,
      required this.idx,
      required this.hour,
      required this.minute});
}

class ResolveLocationEvent extends CartServiceItemEditEvent {
  final double? currentLat;
  final double? currentLon;

  ResolveLocationEvent({
    this.currentLat,
    this.currentLon,
  });
}

class CheckAvailabilityEvent extends CartServiceItemEditEvent {
  final String technicianId;
  final DateTime schedule;
  final String serveTime;
  final String busyMinutes;
  final void Function(bool ok, String msg)? onDone;

  CheckAvailabilityEvent({
    required this.technicianId,
    required this.schedule,
    required this.serveTime,
    required this.busyMinutes,
    this.onDone,
  });
}

class CartServiceItemEditState extends BaseBlocState {
  final PackageServiceEntity? entity;
  final List<CartItemOptionEntity>? selectedOptions;
  final Map<String, int>? numOfOptions;
  final Map<String, bool>? multiTimesOfOptions;
  final Map<String, Map<int, DateTime>>? dateOfOptions;
  final Map<String, Map<int, int>>? hourOfOptions;
  final Map<String, Map<int, int>>? minuteOfOptions;
  final Map<String, Map<int, int>>? surchargeOfOptions;
  final Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>?
      techOfOptions;
  final List<dynamic> technicians;
  final Set<String> checkingTechs;

  CartServiceItemEditState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.selectedOptions,
    this.numOfOptions,
    this.multiTimesOfOptions,
    this.techOfOptions,
    this.dateOfOptions,
    this.hourOfOptions,
    this.minuteOfOptions,
    this.surchargeOfOptions,
    this.entity,
    this.technicians = const [],
    this.checkingTechs = const {},
  });

  factory CartServiceItemEditState.initialize() {
    return CartServiceItemEditState(isInitialLoading: true);
  }

  CartServiceItemEditState clear() {
    return CartServiceItemEditState(isInitialLoading: true);
  }

  CartServiceItemEditState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    Map<String, Map<int, DateTime>>? dateOfOptions,
    Map<String, Map<int, int>>? hourOfOptions,
    Map<String, Map<int, int>>? minuteOfOptions,
    Map<String, Map<int, int>>? surchargeOfOptions,
    Map<String, int>? numOfOptions,
    Map<String, bool>? multiTimesOfOptions,
    PackageServiceEntity? entity,
    List<CartItemOptionEntity>? selectedOptions,
    Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>?
        techOfOptions,
    List<dynamic>? technicians,
    Set<String>? checkingTechs,
  }) {
    return CartServiceItemEditState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      numOfOptions: numOfOptions ?? this.numOfOptions,
      entity: entity ?? this.entity,
      selectedOptions: selectedOptions ?? this.selectedOptions,
      multiTimesOfOptions: multiTimesOfOptions ?? this.multiTimesOfOptions,
      technicians: technicians ?? this.technicians,
      techOfOptions: techOfOptions ?? this.techOfOptions,
      dateOfOptions: dateOfOptions ?? this.dateOfOptions,
      hourOfOptions: hourOfOptions ?? this.hourOfOptions,
      minuteOfOptions: minuteOfOptions ?? this.minuteOfOptions,
      surchargeOfOptions: surchargeOfOptions ?? this.surchargeOfOptions,
      checkingTechs: checkingTechs ?? this.checkingTechs,
    );
  }

  CartServiceItemEditState clearTechnician() {
    return CartServiceItemEditState(
      isInitialLoading: isInitialLoading,
      isLoading: isLoading,
      errorMessage: errorMessage,
      selectedOptions: selectedOptions,
      numOfOptions: numOfOptions,
      multiTimesOfOptions: multiTimesOfOptions,
      dateOfOptions: dateOfOptions,
      technicians: technicians,
      hourOfOptions: hourOfOptions,
      minuteOfOptions: minuteOfOptions,
      techOfOptions: techOfOptions,
      surchargeOfOptions: surchargeOfOptions,
    );
  }
}

class CartServiceItemEditBloc
    extends BaseBloc<CartServiceItemEditEvent, CartServiceItemEditState> {
  final GetTechnicianListWithDistanceUseCase fetchTechnicians;
  final FetchPackageServiceItemUseCase fetchPackageService;
  final FetchPaymentAddressUseCase fetchPaymentAddresses;
  final ForwardGeocodeAddressUseCase forwardGeocodeAddress;
  final CheckTechnicianAvailabilityUseCase checkTechAvailability;

  CartServiceItemEditBloc({
    required this.fetchPackageService,
    required this.fetchTechnicians,
    required this.fetchPaymentAddresses,
    required this.forwardGeocodeAddress,
    required this.checkTechAvailability,
  }) : super(CartServiceItemEditState.initialize()) {
    on<CartServiceItemClearEvent>(_onCartServiceItemClear);
    on<OnCartItemEditEvent>(_onCartItemEdit);
    on<OnInitializeEvent>(_onInitialize);
    on<SelectPackageOption>(_onSelectPackageOption);
    on<UnselectPackageOption>(_onUnselectPackageOption);
    on<ToggleMultipleOption>(_onToggleMultipleOption);
    on<SelectTechnicianEvent>(_onSelectTechnician);
    on<PackageOptionAmountChanged>(_onOptionAmountChanged);
    on<ChangeBookingDateEvent>(_onChangeBookingDate);
    on<ChangeBookingHourMinuteEvent>(_onChangeBookingHourMinute);
    on<ResolveLocationEvent>(_onResolveLocation);
    on<CheckAvailabilityEvent>(_onCheckAvailability);
  }

  Future<void> _onCartServiceItemClear(CartServiceItemClearEvent event,
      Emitter<CartServiceItemEditState> emit) async {
    emit(state.clear());
  }

  Future<void> _onCartItemEdit(
    OnCartItemEditEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    final date0 = <String, Map<int, DateTime>>{};
    final hour0 = <String, Map<int, int>>{};
    final minute0 = <String, Map<int, int>>{};
    final surcharge0 = <String, Map<int, int>>{};

    (event.dateOfOptions ?? {}).forEach((k, v) => date0[k] = _keepIndex0(v));
    (event.hourOfOptions ?? {}).forEach((k, v) => hour0[k] = _keepIndex0(v));
    (event.minuteOfOptions ?? {})
        .forEach((k, v) => minute0[k] = _keepIndex0(v));
    (state.surchargeOfOptions ?? {})
        .forEach((k, v) => surcharge0[k] = _keepIndex0(v));

    emit(state.copyWith(
      selectedOptions: event.selectedOptions,
      numOfOptions: event.numOfOptions,
      hourOfOptions: hour0,
      minuteOfOptions: minute0,
      dateOfOptions: date0,
      multiTimesOfOptions: event.multiTimesOfOptions,
      surchargeOfOptions: surcharge0,
      techOfOptions: event.techOfOptions,
    ));
  }

  bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat == 0 || lon == 0) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  Future<(double?, double?)> _resolveLatLon(
      double? evtLat, double? evtLon) async {
    if (_isValidCoord(evtLat, evtLon)) {
      LogUtils.d(
          '[CartServiceItemEditBloc._resolveLatLon] use event lat/lon: ($evtLat, $evtLon)');
      return (evtLat, evtLon);
    }

    try {
      final List<AddressEntity> list = await fetchPaymentAddresses.exec();
      if (list.isNotEmpty) {
        final a = list.last;
        final addrLat = a.latitude;
        final addrLon = a.longitude;
        if (_isValidCoord(addrLat, addrLon)) {
          LogUtils.d(
              '[CartServiceItemEditBloc._resolveLatLon] use stored lat/lon: ($addrLat, $addrLon)');
          return (addrLat, addrLon);
        }

        final full = (a.address?.trim().isNotEmpty == true)
            ? a.address!.trim()
            : [
                if ((a.street ?? '').trim().isNotEmpty) a.street!.trim(),
                if ((a.ward ?? '').trim().isNotEmpty) a.ward!.trim(),
                if ((a.district ?? '').trim().isNotEmpty) a.district!.trim(),
                if ((a.province ?? '').trim().isNotEmpty) a.province!.trim(),
              ].where((e) => e.isNotEmpty).join(', ');

        if (full.isNotEmpty) {
          final geo = await forwardGeocodeAddress.exec(full);
          final lat = geo?.latitude;
          final lon = geo?.longitude;

          if (_isValidCoord(lat, lon)) {
            LogUtils.d(
                '[CartServiceItemEditBloc._resolveLatLon] use geocoded lat/lon from "$full": ($lat, $lon)');
            return (lat, lon);
          } else {
            LogUtils.d(
                '[CartServiceItemEditBloc._resolveLatLon] geocode returned null (lat or lon) for "$full"');
          }
        } else {
          LogUtils.d(
              '[CartServiceItemEditBloc._resolveLatLon] empty address string to geocode');
        }
      } else {
        LogUtils.d(
            '[CartServiceItemEditBloc._resolveLatLon] address list empty');
      }
    } catch (e) {
      LogUtils.e('CartServiceItemEditBloc._resolveLatLon geocode error: $e');
    }

    LogUtils.d(
        '[CartServiceItemEditBloc._resolveLatLon] no lat/lon resolved -> (null, null)');
    return (null, null);
  }

  FutureOr<void> _onInitialize(
    OnInitializeEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    try {
      emit(state.copyWith(isInitialLoading: true));
      PackageServiceEntity? packageService;
      if (event.prebuilt != null) {
        packageService = event.prebuilt;
      } else {
        fetchPackageService.setParams(event.packageServiceId);
        packageService = await fetchPackageService.exec();
      }

      final (lat, lon) =
          await _resolveLatLon(event.currentLat, event.currentLon);
      List<dynamic> technicians = const [];
      if (_isValidCoord(lat, lon)) {
        technicians =
            await fetchTechnicians.exec(currentLat: lat, currentLon: lon);
      }

      emit(state.copyWith(
        technicians: technicians,
        entity: packageService,
        isInitialLoading: false,
      ));
    } catch (e) {
      LogUtils.e('CartServiceItemEditBloc._onInitialize error: $e');
      emit(state.copyWith(isInitialLoading: false));
    }
  }

  Future<void> _onResolveLocation(
    ResolveLocationEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    try {
      emit(state.copyWith(isLoading: true));
      final (lat, lon) =
          await _resolveLatLon(event.currentLat, event.currentLon);
      final technicians =
          await fetchTechnicians.exec(currentLat: lat, currentLon: lon);
      emit(state.copyWith(technicians: technicians, isLoading: false));
    } catch (e) {
      LogUtils.e('[ResolveLocation] $e');
      emit(state.copyWith(isLoading: false));
    }
  }

  FutureOr<void> _onUnselectPackageOption(
      UnselectPackageOption event, Emitter<CartServiceItemEditState> emit) {
    final selectedOptions =
        List<CartItemOptionEntity>.of(state.selectedOptions ?? []);
    selectedOptions.removeWhere((e) => e.id == event.option.id);
    final numOfOptions = Map<String, int>.of(state.numOfOptions ?? {});
    numOfOptions[event.option.id] = 0;
    emit(state.copyWith(
        selectedOptions: selectedOptions, numOfOptions: numOfOptions));
  }

  FutureOr<void> _onToggleMultipleOption(
    ToggleMultipleOption event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    final optionId = event.option.id;

    final multi = Map<String, bool>.of(state.multiTimesOfOptions ?? {});
    final newVal = !(multi[optionId] ?? false);
    multi[optionId] = newVal;

    final dateOf =
        Map<String, Map<int, DateTime>>.of(state.dateOfOptions ?? {});
    final hourOf = Map<String, Map<int, int>>.of(state.hourOfOptions ?? {});
    final minuteOf = Map<String, Map<int, int>>.of(state.minuteOfOptions ?? {});
    final surchargeOf =
        Map<String, Map<int, int>>.of(state.surchargeOfOptions ?? {});

    dateOf[optionId] = _keepIndex0(dateOf[optionId] ?? {});
    hourOf[optionId] = _keepIndex0(hourOf[optionId] ?? {});
    minuteOf[optionId] = _keepIndex0(minuteOf[optionId] ?? {});
    surchargeOf[optionId] = _keepIndex0(surchargeOf[optionId] ?? {});
    if (newVal) {
      _ensureNowForIndex0(
        optionId: optionId,
        dateOfOptions: dateOf,
        hourOfOptions: hourOf,
        minuteOfOptions: minuteOf,
        cartEntity: null,
      );
    }
    emit(state.copyWith(
      multiTimesOfOptions: multi,
      dateOfOptions: dateOf,
      hourOfOptions: hourOf,
      minuteOfOptions: minuteOf,
      surchargeOfOptions: surchargeOf,
    ));
  }

  FutureOr<void> _onSelectPackageOption(
      SelectPackageOption event, Emitter<CartServiceItemEditState> emit) {
    final selectedOptions =
        List<CartItemOptionEntity>.of(state.selectedOptions ?? []);
    selectedOptions.add(event.option);
    final numOfOptions = Map<String, int>.of(state.numOfOptions ?? {});
    numOfOptions[event.option.id] = 1;
    emit(state.copyWith(
        selectedOptions: selectedOptions, numOfOptions: numOfOptions));
  }

  FutureOr<void> _onSelectTechnician(
      SelectTechnicianEvent event, Emitter<CartServiceItemEditState> emit) {
    final techOfOptions =
        Map<String, Map<int, List<ExpertiseTechnicianDistanceEntity>>>.of(
            state.techOfOptions ?? {});
    final byIdx = Map<int, List<ExpertiseTechnicianDistanceEntity>>.of(
        techOfOptions[event.option.id] ?? {});
    byIdx[event.idx] =
        List<ExpertiseTechnicianDistanceEntity>.of(event.entities);
    techOfOptions[event.option.id] = byIdx;
    emit(state.copyWith(techOfOptions: techOfOptions));
  }

  FutureOr<void> _onOptionAmountChanged(PackageOptionAmountChanged event,
      Emitter<CartServiceItemEditState> emit) {
    final numOfOptions = Map<String, int>.of(state.numOfOptions ?? {});
    numOfOptions[event.option.id] = event.numOfOption;
    emit(state.copyWith(numOfOptions: numOfOptions));
  }

  FutureOr<void> _onChangeBookingDate(
    ChangeBookingDateEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    final dateOfOptions =
        Map<String, Map<int, DateTime>>.of(state.dateOfOptions ?? {});
    final map0 = Map<int, DateTime>.of(dateOfOptions[event.option.id] ?? {});
    map0[0] = event.datetime;
    dateOfOptions[event.option.id] = {0: map0[0]!};
    emit(state.copyWith(dateOfOptions: dateOfOptions));
  }

  FutureOr<void> _onChangeBookingHourMinute(
    ChangeBookingHourMinuteEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    final hourOfOptions =
        Map<String, Map<int, int>>.of(state.hourOfOptions ?? {});
    final minuteOfOptions =
        Map<String, Map<int, int>>.of(state.minuteOfOptions ?? {});
    final surchargeOfOptions =
        Map<String, Map<int, int>>.of(state.surchargeOfOptions ?? {});

    final h = Map<int, int>.of(hourOfOptions[event.option.id] ?? {});
    final m = Map<int, int>.of(minuteOfOptions[event.option.id] ?? {});
    final s = Map<int, int>.of(surchargeOfOptions[event.option.id] ?? {});

    h[0] = event.hour;
    m[0] = event.minute;
    s[0] = DatetimeUtils.getSurchargeTimeInRange(
      time: event.time,
      listSurcharge: event.cartEntity.surcharges
          .where((e) => e.type == SurchargeType.time)
          .toList(),
    );

    hourOfOptions[event.option.id] = {0: h[0]!};
    minuteOfOptions[event.option.id] = {0: m[0]!};
    surchargeOfOptions[event.option.id] = {0: s[0]!};

    emit(state.copyWith(
      hourOfOptions: hourOfOptions,
      minuteOfOptions: minuteOfOptions,
      surchargeOfOptions: surchargeOfOptions,
    ));
  }

  Future<void> _onCheckAvailability(
    CheckAvailabilityEvent e,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    final s1 = Set<String>.from(state.checkingTechs)..add(e.technicianId);
    emit(state.copyWith(checkingTechs: s1));

    try {
      checkTechAvailability.setParams(
        CheckTechnicianAvailabilityParams(
          technicianId: e.technicianId,
          schedule: e.schedule,
          serveTime: e.serveTime,
          busyMinutes: e.busyMinutes,
        ),
      );
      final res = await checkTechAvailability.exec();
      final ok = res.status == AvailabilityStatus.available;
      e.onDone?.call(ok, res.message);
    } catch (_) {
      e.onDone?.call(false, 'Không kiểm tra được lịch KTV.');
    } finally {
      final s2 = Set<String>.from(state.checkingTechs)..remove(e.technicianId);
      emit(state.copyWith(checkingTechs: s2));
    }
  }
}

Map<int, T> _keepIndex0<T>(Map<int, T>? src) {
  if (src == null || src.isEmpty) return {};
  final k0 = src.containsKey(0) ? 0 : src.keys.reduce((a, b) => a < b ? a : b);
  return {0: src[k0]!};
}

void _ensureNowForIndex0({
  required String optionId,
  required Map<String, Map<int, DateTime>> dateOfOptions,
  required Map<String, Map<int, int>> hourOfOptions,
  required Map<String, Map<int, int>> minuteOfOptions,
  required CartEntity? cartEntity,
}) {
  final now = DateTime.now();
  final dMap = Map<int, DateTime>.of(dateOfOptions[optionId] ?? {});
  final hMap = Map<int, int>.of(hourOfOptions[optionId] ?? {});
  final mMap = Map<int, int>.of(minuteOfOptions[optionId] ?? {});
  if (!dMap.containsKey(0)) {
    dMap[0] = DateTime(now.year, now.month, now.day);
  }
  if (!hMap.containsKey(0)) hMap[0] = now.hour;
  if (!mMap.containsKey(0)) mMap[0] = now.minute;
  dateOfOptions[optionId] = {0: dMap[0]!};
  hourOfOptions[optionId] = {0: hMap[0]!};
  minuteOfOptions[optionId] = {0: mMap[0]!};
}
