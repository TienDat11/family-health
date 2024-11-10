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
import 'package:glasses/shared/utils/log_utils.dart';

sealed class CartServiceItemEditEvent extends BaseEvent {}

class OnInitializeEvent extends CartServiceItemEditEvent {
  final String packageServiceId;
  OnInitializeEvent({required this.packageServiceId});
}

class SelectPackageOption extends CartServiceItemEditEvent {
  final PackageServiceOptionEntity option;

  SelectPackageOption({required this.option});
}

class PackageOptionAmountChanged extends CartServiceItemEditEvent {
  final int numOfOption;
  PackageOptionAmountChanged({required this.numOfOption});
}

class SelectTechnicianEvent extends CartServiceItemEditEvent {
  final TechnicianEntity entity;

  SelectTechnicianEvent({required this.entity});
}

class ChangeBookingDateEvent extends CartServiceItemEditEvent {
  final DateTime datetime;

  ChangeBookingDateEvent({required this.datetime});
}

class CartServiceItemEditState extends BaseBlocState {
  final PackageServiceEntity? entity;
  final CartItemOptionEntity? optionSelected;
  final TechnicianEntity? technicianSelected;
  final List<TechnicianEntity> technicians;
  final DateTime? bookingDate;
  final int? numOfOption;

  CartServiceItemEditState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.optionSelected,
    this.entity,
    this.numOfOption,
    this.technicianSelected,
    this.technicians = const [],
    this.bookingDate,
  });

  factory CartServiceItemEditState.initialize() {
    return CartServiceItemEditState(
      isInitialLoading: true,
      bookingDate: DateTime.now(),
    );
  }

  CartServiceItemEditState copyWith({
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
    DateTime? bookingDate,
    int? numOfOption,
    PackageServiceEntity? entity,
    PackageServiceOptionEntity? optionSelected,
    TechnicianEntity? technicianSelected,
    List<TechnicianEntity>? technicians,
  }) {
    return CartServiceItemEditState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      bookingDate: bookingDate ?? this.bookingDate,
      numOfOption: numOfOption ?? this.numOfOption,
      entity: entity ?? this.entity,
      optionSelected: optionSelected ?? this.optionSelected,
      technicianSelected: technicianSelected ?? this.technicianSelected,
      technicians: technicians ?? this.technicians,
    );
  }

  CartServiceItemEditState clearTechnician() {
    return CartServiceItemEditState(
      isInitialLoading: isInitialLoading,
      isLoading: isLoading,
      errorMessage: errorMessage,
      bookingDate: bookingDate,
      optionSelected: optionSelected,
      technicianSelected: null,
      technicians: technicians,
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
    on<OnInitializeEvent>(_onInitialize);
    on<SelectPackageOption>(_onSelectPackageOption);
    on<SelectTechnicianEvent>(_onSelectTechnician);
    on<PackageOptionAmountChanged>(_onOptionAmountChanged);
    on<ChangeBookingDateEvent>(_onChangeBookingDate);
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

  FutureOr<void> _onSelectPackageOption(
    SelectPackageOption event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(optionSelected: event.option, numOfOption: 1));
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectTechnician(
    SelectTechnicianEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    TechnicianEntity? selected = state.technicianSelected;
    if (selected?.id == event.entity.id) {
      // Remove
      emit(state.clearTechnician());
    } else {
      // Add
      emit(state.copyWith(technicianSelected: event.entity));
    }

    LogUtils.methodOut();
  }

  FutureOr<void> _onOptionAmountChanged(
    PackageOptionAmountChanged event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(numOfOption: event.numOfOption));
    LogUtils.methodOut();
  }

  FutureOr<void> _onChangeBookingDate(
    ChangeBookingDateEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(bookingDate: event.datetime));
    LogUtils.methodOut();
  }
}
