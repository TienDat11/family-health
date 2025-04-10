import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_detail_event.dart';
part 'technician_detail_state.dart';

class TechnicianDetailBloc
    extends BaseBloc<TechnicianDetailEvent, TechnicianDetailState> {
  final FetchTechnicianUseCase fetchTechnician;
  final List<PackageServiceEntity> selectedPackages;

  TechnicianDetailBloc({
    required this.fetchTechnician,
    this.selectedPackages = const [],
  }) : super(TechnicianDetailState.initial()) {
    on<InitialStaffDetailEvent>(_onInitialStaffDetail);
    on<OnPackageSelectedEvent>(_onPackageSelectedEvent);
  }

  List<PackageServiceEntity> covertToServices({
    required List<TechnicianServiceTypeModel> services,
  }) {
    List<PackageServiceEntity> results = [];
    for (TechnicianServiceTypeModel e in services) {
      final idx = results.indexWhere((item) => item.id == e.service?.id);
      if (idx == -1) {
        PackageServiceEntity? service = e.service?.toEntity();
        if (e.comboPackage != null) {
          service?.options.add(e.comboPackage!.toEntity());
        }
        if (service != null) {
          results.add(service);
        }
      } else {
        PackageServiceEntity service = results.elementAt(idx);
        if (e.comboPackage != null) {
          service.options.add(e.comboPackage!.toEntity());
        }
      }
    }
    return results;
  }

  FutureOr<void> _onInitialStaffDetail(
    InitialStaffDetailEvent event,
    Emitter<TechnicianDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchTechnician.setParams(event.id);
      ExpertiseTechnicianModel model = await fetchTechnician.exec();
      TechnicianEntity technician = model.technician.toListEntity();
      List<PackageServiceEntity> services = covertToServices(
        services: model.technicianServices ?? [],
      );
      emit(state.copyWith(
        technician: technician,
        isInitialLoading: false,
        services: services,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onPackageSelectedEvent(
    OnPackageSelectedEvent event,
    Emitter<TechnicianDetailState> emit,
  ) async {
    List<String> selectedServices = List.from(state.selectedServices);
    if (!selectedServices.contains(event.id)) {
      selectedServices.add(event.id);
    } else {
      selectedServices.remove(event.id);
    }
    emit(state.copyWith(selectedServices: selectedServices));
  }
}
