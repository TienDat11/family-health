import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'service_registration_event.dart';
part 'service_registration_state.dart';

class ServiceRegistrationBloc
    extends BaseBloc<ServiceRegistrationEvent, ServiceRegistrationState> {
  final FetchServiceRegistrationUseCase fetchRegistrationServices;
  final PostServiceRegistrationUseCase postServiceRegistrationUseCase;

  ServiceRegistrationBloc({
    required this.fetchRegistrationServices,
    required this.postServiceRegistrationUseCase,
  }) : super(ServiceRegistrationState.initialize()) {
    on<InitialServiceRegistrationEvent>(_onInitialServiceRegistration);
    on<SelectServiceRegistrationEvent>(_onSelectServiceRegistration);
    on<UnselectServiceRegistrationEvent>(_onUnselectServiceRegistration);
    on<UpdateServiceRegistrationEvent>(_onUpdateServiceRegistration);
  }

  FutureOr<void> _onInitialServiceRegistration(
    InitialServiceRegistrationEvent event,
    Emitter<ServiceRegistrationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchRegistrationServices.setParams(ServiceParams(page: 1, limited: 20));
      ApiListResponse<ServiceModel> results =
          await fetchRegistrationServices.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entities: results.items.map((e) => e.toEntity()).toList(),
      ));
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectServiceRegistration(
    SelectServiceRegistrationEvent event,
    Emitter<ServiceRegistrationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<String> ids = List.of(state.selectedIds);
      if (event.packageServiceId != null) {
        ids.add(event.packageServiceId!);
        final idx = state.entities.indexWhere((e) => e.id == event.serviceId);
        if (idx != -1) {
          if (state.entities[idx].options.every((e) => ids.contains(e.id))) {
            ids.add(event.serviceId);
          }
        }
      } else {
        ids.add(event.serviceId);
        final idx = state.entities.indexWhere((e) => e.id == event.serviceId);
        if (idx != -1) {
          for (var e in state.entities[idx].options) {
            ids.add(e.id);
          }
        }
      }
      emit(state.copyWith(
        selectedIds: ids,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUnselectServiceRegistration(
    UnselectServiceRegistrationEvent event,
    Emitter<ServiceRegistrationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      List<String> ids = List.of(state.selectedIds);
      if (event.packageServiceId != null) {
        ids.remove(event.packageServiceId!);
        final idx = state.entities.indexWhere((e) => e.id == event.serviceId);
        if (idx != -1) {
          if (state.entities[idx].options.any((e) => !ids.contains(e.id))) {
            ids.remove(event.serviceId);
          }
        }
      } else {
        ids.remove(event.serviceId);
        final idx = state.entities.indexWhere((e) => e.id == event.serviceId);
        if (idx != -1) {
          for (var e in state.entities[idx].options) {
            ids.remove(e.id);
          }
        }
      }
      emit(state.copyWith(
        selectedIds: ids,
      ));
    } catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onUpdateServiceRegistration(
    UpdateServiceRegistrationEvent event,
    Emitter<ServiceRegistrationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      List<RegistrationServiceItemParams> items = [];
      for (var e in state.entities) {
        for (var o in e.options) {
          if (state.selectedIds.contains(o.id)) {
            items.add(RegistrationServiceItemParams(
              serviceId: e.id,
              serviceTypeComboPackageId: o.id,
            ));
          }
        }
      }

      postServiceRegistrationUseCase.setParams(RegistrationServiceParams(
        id: event.technicianId,
        items: items,
      ));
      await postServiceRegistrationUseCase.exec();
      emit(state.copyWith(isLoading: false));
      event.onSuccess?.call();
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      event.onFailure?.call();
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
