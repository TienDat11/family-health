import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/technician_service_type_model.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/usecases/order_favourite_save_usecase.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_detail_event.dart';
part 'technician_detail_state.dart';

class TechnicianDetailBloc
    extends BaseBloc<TechnicianDetailEvent, TechnicianDetailState> {
  final FetchTechnicianUseCase fetchTechnician;
  final TechnicianFavouriteSaveUsecase technicianFavouriteSave;
  final CheckFavouriteTechnicianUseCase checkFavouriteTechnician;

  TechnicianDetailBloc({
    required this.fetchTechnician,
    required this.technicianFavouriteSave,
    required this.checkFavouriteTechnician,
  }) : super(TechnicianDetailState.initial()) {
    on<InitialStaffDetailEvent>(_onInitialStaffDetail);
    on<OnPackageSelectedEvent>(_onPackageSelectedEvent);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  List<ServiceEntity> covertToPackages({
    required List<TechnicianServiceTypeModel> services,
  }) {
    List<ServiceEntity> results = [];
    for (TechnicianServiceTypeModel e in services) {
      results.add(e.package!.toEntity());
    }
    return results;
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
      TechnicianEntity? technician = model.technician.model?.toListEntity();
      List<PackageServiceEntity> services = covertToServices(
        services: model.technicianServices ?? [],
      );
      List<ServiceEntity> packages = covertToPackages(
        services: model.technicianServices ?? [],
      );
      checkFavouriteTechnician.setParams(event.id);
      final checkResult = await checkFavouriteTechnician.exec();
      emit(state.copyWith(
        technician: technician,
        expertiseId: event.id,
        isInitialLoading: false,
        services: services,
        packages: packages,
        isFavorite: checkResult.favourites?.isFavourite ?? false,
        isFavoritedInBackend: checkResult.isFavourite,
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
    List<PackageServiceEntity> selectedPackages =
        List.from(state.selectedPackages);
    List<PackageServiceEntity> packages = List.from(state.services);
    if (!selectedPackages.map((e) => e.id).contains(event.id)) {
      selectedPackages.add(packages.firstWhere((e) => e.id == event.id));
    } else {
      selectedPackages.removeWhere((e) => e.id == event.id);
    }
    emit(state.copyWith(selectedPackages: selectedPackages));
  }

  FutureOr<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<TechnicianDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      final id = state.expertiseId;
      if (id == null || id.isEmpty) {
        LogUtils.e("Technician id is null/empty – cannot toggle favorite.");
        return;
      }

      if (state.isFavoritedInBackend) {
        emit(state.copyWith(isFavorite: false));
        return;
      }

      technicianFavouriteSave.setParams(id);
      await technicianFavouriteSave.exec();
      FavoriteEventBus.I.fire(type: FavouriteType.technician);
      emit(state.copyWith(
        isFavorite: true,
        isFavoritedInBackend: true,
      ));
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
    }
    LogUtils.methodOut();
  }
}
