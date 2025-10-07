import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_services_event.dart';
part 'technician_services_state.dart';

class TechnicianServicesBloc
    extends BaseBloc<TechnicianServicesEvent, TechnicianServicesState> {
  final FetchServiceRegistrationUseCase fetchRegistrationServices;
  final UpdateServiceRegistrationUseCase updateServiceRegistrationUseCase;
  final RemoveServiceRegistrationUseCase removeServiceRegistrationUseCase;
  final FetchTechnicianUseCase fetchTechnician;

  TechnicianServicesBloc({
    required this.fetchRegistrationServices,
    required this.updateServiceRegistrationUseCase,
    required this.removeServiceRegistrationUseCase,
    required this.fetchTechnician,
  }) : super(TechnicianServicesState.initialize()) {
    on<InitialServiceRegistrationEvent>(_onInitialServiceRegistration);
    on<SelectServiceRegistrationEvent>(_onSelectServiceRegistration);
    on<UnselectServiceRegistrationEvent>(_onUnselectServiceRegistration);
    on<UpdateServiceRegistrationEvent>(_onUpdateServiceRegistration);
  }

  FutureOr<void> _onInitialServiceRegistration(
    InitialServiceRegistrationEvent event,
    Emitter<TechnicianServicesState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchTechnician.setParams(event.technicianId);
      final ExpertiseTechnicianModel model = await fetchTechnician.exec();

      fetchRegistrationServices.setParams(ServiceParams(page: 1, limited: 100));
      ApiListResponse<ServiceModel> results =
          await fetchRegistrationServices.exec();
      emit(state.copyWith(
        isInitialLoading: false,
        entities: results.items.map((e) => e.toEntity()).toList(),
        beforeIds: Set.from(model.technicianServices ?? []),
      ));

      for (TechnicianServiceTypeModel technicianService
          in (model.technicianServices ?? [])) {
        _onSelectServiceRegistration(
          SelectServiceRegistrationEvent(
            serviceId: technicianService.comboPackage?.serviceId ?? '',
            packageServiceId: technicianService.comboPackage?.id,
          ),
          emit,
        );
      }
    } catch (e) {
      LogUtils.e(e.toString());
      emit(state.copyWith(isInitialLoading: false));
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectServiceRegistration(
    SelectServiceRegistrationEvent event,
    Emitter<TechnicianServicesState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      Set<String> ids = Set.of(state.selectedIds);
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
    Emitter<TechnicianServicesState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      Set<String> ids = Set.of(state.selectedIds);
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
    Emitter<TechnicianServicesState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      emit(state.copyWith(isLoading: true));
      List<RegistrationServiceItemParams> items = [];
      final beforePackageIds = state.beforeIds
          .map((e) => e.comboPackage?.id)
          .whereType<String>()
          .toList();
      for (var e in state.entities) {
        for (var o in e.options) {
          if (state.selectedIds.contains(o.id) &&
              !beforePackageIds.contains(o.id)) {
            items.add(RegistrationServiceItemParams(
              serviceId: e.id,
              serviceTypeComboPackageId: o.id,
            ));
          }
        }
      }

      updateServiceRegistrationUseCase.setExpertiseId(event.expertiseId);

      updateServiceRegistrationUseCase
          .setParams(UpdateRegistrationServiceParams(
        id: event.technicianId,
        items: items,
      ));

      final removedRecordIds = state.beforeIds
          .where((e) {
            return e.comboPackage != null &&
                !state.selectedIds.contains(e.comboPackage!.id);
          })
          .map((e) => e.id) // record id in DB
          .toList();

      await Future.wait([
        ...removedRecordIds.map((id) {
          removeServiceRegistrationUseCase.setParams(id);
          return removeServiceRegistrationUseCase.exec();
        }),
      ]);

      await updateServiceRegistrationUseCase.exec();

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
