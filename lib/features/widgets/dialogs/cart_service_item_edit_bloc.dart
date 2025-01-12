import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

sealed class CartServiceItemEditEvent extends BaseEvent {}

class OnInitializeEvent extends CartServiceItemEditEvent {
  final String packageServiceId;
  OnInitializeEvent({required this.packageServiceId});
}

class OnCartItemEditEvent extends CartServiceItemEditEvent {
  final List<CartItemOptionEntity>? selectedOptions;
  final Map<String, int>? numOfOptions;
  final Map<String, Map<int, int>>? hourOfOptions;
  final Map<String, Map<int, int>>? minuteOfOptions;
  final Map<String, Map<int, DateTime>>? dateOfOptions;
  final Map<String, bool>? multiTimesOfOptions;
  final Map<String, Map<int, List<TechnicianEntity>>>? techOfOptions;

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

  PackageOptionAmountChanged({
    required this.option,
    required this.numOfOption,
  });
}

class SelectTechnicianEvent extends CartServiceItemEditEvent {
  final CartItemOptionEntity option;
  final int idx;
  final List<TechnicianEntity> entities;

  SelectTechnicianEvent({
    required this.option,
    required this.idx,
    required this.entities,
  });
}

class ChangeBookingDateEvent extends CartServiceItemEditEvent {
  final CartItemOptionEntity option;
  final int idx;
  final DateTime datetime;

  ChangeBookingDateEvent({
    required this.datetime,
    required this.idx,
    required this.option,
  });
}

class ChangeBookingHourMinuteEvent extends CartServiceItemEditEvent {
  final CartEntity cartEntity;
  final CartItemOptionEntity option;
  final int idx;
  final int hour;
  final int minute;

  String get time {
    return "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";
  }

  ChangeBookingHourMinuteEvent({
    required this.cartEntity,
    required this.option,
    required this.idx,
    required this.hour,
    required this.minute,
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
  final Map<String, Map<int, List<TechnicianEntity>>>? techOfOptions;
  final List<TechnicianEntity> technicians;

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
  });

  factory CartServiceItemEditState.initialize() {
    return CartServiceItemEditState(
      isInitialLoading: true,
    );
  }

  CartServiceItemEditState clear() {
    return CartServiceItemEditState(
      isInitialLoading: true,
    );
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
    Map<String, Map<int, List<TechnicianEntity>>>? techOfOptions,
    List<TechnicianEntity>? technicians,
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
  final GetTechnicianListUseCase fetchTechnicians;
  final FetchPackageServiceItemUseCase fetchPackageService;

  CartServiceItemEditBloc({
    required this.fetchPackageService,
    required this.fetchTechnicians,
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
  }

  Future<void> _onCartServiceItemClear(
    CartServiceItemClearEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.clear());
    LogUtils.methodOut();
  }

  Future<void> _onCartItemEdit(
    OnCartItemEditEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(
      selectedOptions: event.selectedOptions,
      numOfOptions: event.numOfOptions,
      hourOfOptions: event.hourOfOptions,
      minuteOfOptions: event.minuteOfOptions,
      dateOfOptions: event.dateOfOptions,
      multiTimesOfOptions: event.multiTimesOfOptions,
      techOfOptions: event.techOfOptions,
    ));
    LogUtils.methodOut();
  }

  FutureOr<void> _onInitialize(
    OnInitializeEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<TechnicianEntity> entities = await fetchTechnicians.exec();
      fetchPackageService.setParams(event.packageServiceId);
      PackageServiceEntity packageService = await fetchPackageService.exec();
      emit(state.copyWith(
        technicians: entities,
        isInitialLoading: false,
        entity: packageService,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUnselectPackageOption(
    UnselectPackageOption event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    List<CartItemOptionEntity> selectedOptions =
        List.of(state.selectedOptions ?? []);
    selectedOptions.removeWhere((e) => e.id == event.option.id);

    Map<String, int> numOfOptions = Map.of(state.numOfOptions ?? {});
    numOfOptions[event.option.id] = 0;

    emit(state.copyWith(
      selectedOptions: selectedOptions,
      numOfOptions: numOfOptions,
    ));
    LogUtils.methodOut();
  }

  FutureOr<void> _onToggleMultipleOption(
    ToggleMultipleOption event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    Map<String, bool> multiTimesOfOptions =
        Map.of(state.multiTimesOfOptions ?? {});
    Map<String, Map<int, List<TechnicianEntity>>> techOfOptions =
        Map.of(state.techOfOptions ?? {});

    multiTimesOfOptions[event.option.id] =
        !(multiTimesOfOptions[event.option.id] ?? false);

    techOfOptions[event.option.id] = {};

    emit(state.copyWith(
      multiTimesOfOptions: multiTimesOfOptions,
      techOfOptions: techOfOptions,
    ));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectPackageOption(
    SelectPackageOption event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    List<CartItemOptionEntity> selectedOptions =
        List.of(state.selectedOptions ?? []);
    selectedOptions.add(event.option);
    Map<String, int> numOfOptions = Map.of(state.numOfOptions ?? {});
    numOfOptions[event.option.id] = 1;

    emit(state.copyWith(
      selectedOptions: selectedOptions,
      numOfOptions: numOfOptions,
    ));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectTechnician(
    SelectTechnicianEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    Map<String, Map<int, List<TechnicianEntity>>> techOfOptions =
        Map.of(state.techOfOptions ?? {});
    Map<int, List<TechnicianEntity>> techOfOption =
        Map.of(techOfOptions[event.option.id] ?? {});
    techOfOption[event.idx] = List.of(event.entities);
    techOfOptions[event.option.id] = techOfOption;
    emit(state.copyWith(techOfOptions: techOfOptions));
    LogUtils.methodOut();
  }

  FutureOr<void> _onOptionAmountChanged(
    PackageOptionAmountChanged event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    Map<String, int> numOfOptions = Map.of(state.numOfOptions ?? {});
    numOfOptions[event.option.id] = event.numOfOption;
    emit(state.copyWith(numOfOptions: numOfOptions));
    LogUtils.methodOut();
  }

  FutureOr<void> _onChangeBookingDate(
    ChangeBookingDateEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    Map<String, Map<int, DateTime>> dateOfOptions =
        Map.of(state.dateOfOptions ?? {});
    Map<int, DateTime> datesOfOption =
        Map.of(dateOfOptions[event.option.id] ?? {});
    datesOfOption[event.idx] = event.datetime;
    dateOfOptions[event.option.id] = datesOfOption;
    emit(state.copyWith(dateOfOptions: dateOfOptions));
    LogUtils.methodOut();
  }

  FutureOr<void> _onChangeBookingHourMinute(
    ChangeBookingHourMinuteEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    Map<String, Map<int, int>> hourOfOptions =
        Map.of(state.hourOfOptions ?? {});
    Map<int, int> hourOfOption = Map.of(hourOfOptions[event.option.id] ?? {});
    hourOfOption[event.idx] = event.hour;
    hourOfOptions[event.option.id] = hourOfOption;

    Map<String, Map<int, int>> minuteOfOptions =
        Map.of(state.minuteOfOptions ?? {});
    Map<int, int> minuteOfOption =
        Map.of(minuteOfOptions[event.option.id] ?? {});
    minuteOfOption[event.idx] = event.minute;
    minuteOfOptions[event.option.id] = minuteOfOption;

    for (var surcharge in event.cartEntity.surcharges) {
      print("MICA::: [f:${surcharge.from}, t: ${surcharge.to}]");
    }

    Map<String, Map<int, int>> surchargeOfOptions =
        Map.of(state.surchargeOfOptions ?? {});
    Map<int, int> surchargeOfOption =
        Map.of(surchargeOfOptions[event.option.id] ?? {});
    surchargeOfOption[event.idx] = DatetimeUtils.getSurchargeTimeInRange(
      time: event.time,
      listSurcharge: event.cartEntity.surcharges
          .where((e) => e.type == SurchargeType.time)
          .toList(),
    );
    surchargeOfOptions[event.option.id] = surchargeOfOption;
    print("MICA::: $surchargeOfOptions :::");
    emit(state.copyWith(
      hourOfOptions: hourOfOptions,
      minuteOfOptions: minuteOfOptions,
      surchargeOfOptions: surchargeOfOptions,
    ));
    LogUtils.methodOut();
  }
}
