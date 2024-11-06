import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

sealed class CartServiceItemEditEvent extends BaseEvent {}

class OnInitializeEvent extends CartServiceItemEditEvent {}

class SelectPackageOption extends CartServiceItemEditEvent {
  final PackageServiceOptionEntity option;

  SelectPackageOption({required this.option});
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
  final PackageServiceOptionEntity? optionSelected;
  final TechnicianEntity? technicianSelected;
  final List<TechnicianEntity> technicians;
  final DateTime? bookingDate;

  CartServiceItemEditState({
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
    this.optionSelected,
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
    PackageServiceOptionEntity? optionSelected,
    TechnicianEntity? technicianSelected,
    List<TechnicianEntity>? technicians,
  }) {
    return CartServiceItemEditState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      bookingDate: bookingDate ?? this.bookingDate,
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

  CartServiceItemEditBloc({
    required this.fetchTechnicians,
  }) : super(CartServiceItemEditState.initialize()) {
    on<OnInitializeEvent>(_onInitialize);
    on<SelectPackageOption>(_onSelectPackageOption);
    on<SelectTechnicianEvent>(_onSelectTechnician);
    on<ChangeBookingDateEvent>(_onChangeBookingDate);
  }

  FutureOr<void> _onInitialize(
    OnInitializeEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<TechnicianEntity> entities = await fetchTechnicians.exec();
      emit(state.copyWith(technicians: entities, isInitialLoading: false));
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
    emit(state.copyWith(optionSelected: event.option));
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

  FutureOr<void> _onChangeBookingDate(
    ChangeBookingDateEvent event,
    Emitter<CartServiceItemEditState> emit,
  ) {
    LogUtils.methodIn();
    emit(state.copyWith(bookingDate: event.datetime));
    LogUtils.methodOut();
  }
}
