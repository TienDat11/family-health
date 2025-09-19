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
  final FavouriteUpdateUseCase favouriteUpdateUseCase;

  TechnicianDetailBloc({
    required this.fetchTechnician,
    required this.technicianFavouriteSave,
    required this.checkFavouriteTechnician,
    required this.favouriteUpdateUseCase,
  }) : super(TechnicianDetailState.initial()) {
    on<InitialStaffDetailEvent>(_onInitialStaffDetail);
    on<OnPackageSelectedEvent>(_onPackageSelectedEvent);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  List<ServiceEntity> covertToPackages({
    required List<TechnicianServiceTypeModel> services,
  }) {
    final results = <ServiceEntity>[];
    for (final e in services) {
      if (e.package != null) {
        results.add(e.package!.toEntity());
      }
    }
    return results;
  }

  List<PackageServiceEntity> covertToServices({
    required List<TechnicianServiceTypeModel> services,
  }) {
    final results = <PackageServiceEntity>[];
    for (final e in services) {
      final idx = results.indexWhere((item) => item.id == e.service?.id);
      if (idx == -1) {
        final service = e.service?.toEntity();
        if (service != null) {
          if (e.comboPackage != null) {
            service.options.add(e.comboPackage!.toEntity());
          }
          results.add(service);
        }
      } else {
        final service = results.elementAt(idx);
        if (e.comboPackage != null) {
          service.options.add(e.comboPackage!.toEntity());
        }
      }
    }
    return results;
  }

  Future<void> _onInitialStaffDetail(
    InitialStaffDetailEvent event,
    Emitter<TechnicianDetailState> emit,
  ) async {
    try {
      fetchTechnician.setParams(event.id);
      final model = await fetchTechnician.exec();
      final technician = model.technician.model?.toListEntity();
      final services =
          covertToServices(services: model.technicianServices ?? []);
      final packages =
          covertToPackages(services: model.technicianServices ?? []);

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
        favouriteId: checkResult.favourites?.id,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e(e.toString());
    }
  }

  Future<void> _onPackageSelectedEvent(
    OnPackageSelectedEvent event,
    Emitter<TechnicianDetailState> emit,
  ) async {
    final selected = List<PackageServiceEntity>.from(state.selectedPackages);
    final packages = List<PackageServiceEntity>.from(state.services);
    if (!selected.map((e) => e.id).contains(event.id)) {
      selected.add(packages.firstWhere((e) => e.id == event.id));
    } else {
      selected.removeWhere((e) => e.id == event.id);
    }
    emit(state.copyWith(selectedPackages: selected));
  }

  Future<void> _onToggleFavorite(
      ToggleFavoriteEvent event, Emitter<TechnicianDetailState> emit) async {
    try {
      final id = state.expertiseId;
      if (id == null || id.isEmpty) return;

      if (state.isFavoritedInBackend && state.favouriteId != null) {
        final next = !state.isFavorite;
        favouriteUpdateUseCase.setParams(FavouriteUpdateParams(
          favouriteId: state.favouriteId!,
          type: FavouriteType.technician,
          targetId: id,
          isFavorite: next,
        ));
        await favouriteUpdateUseCase.exec();
        emit(state.copyWith(isFavorite: next));
        FavoriteEventBus.I.fire(
            type: FavouriteType.technician, targetId: id, isFavorite: next);
        return;
      }

      technicianFavouriteSave.setParams(id);
      await technicianFavouriteSave.exec();

      checkFavouriteTechnician.setParams(id);
      final checked = await checkFavouriteTechnician.exec();

      emit(state.copyWith(
        isFavorite: true,
        isFavoritedInBackend: true,
        favouriteId: checked.favourites?.id,
      ));
      FavoriteEventBus.I
          .fire(type: FavouriteType.technician, targetId: id, isFavorite: true);
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
    }
  }
}
