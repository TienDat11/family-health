import 'dart:async';
import 'dart:convert';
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
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';
import 'package:glasses/domain/entities/expertise_technician_distance_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/usecases/order_favourite_save_usecase.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'technician_detail_event.dart';
part 'technician_detail_state.dart';

class TechnicianDetailBloc extends BaseBloc<TechnicianDetailEvent, TechnicianDetailState> {
  final FetchTechnicianUseCase fetchTechnician;
  final TechnicianFavouriteSaveUsecase technicianFavouriteSave;
  final CheckFavouriteTechnicianUseCase checkFavouriteTechnician;
  final FavouriteUpdateUseCase favouriteUpdateUseCase;
  final FetchPaymentAddressUseCase fetchPaymentAddresses;
  final GetTechnicianListWithDistanceUseCase fetchTechniciansWithDistance;
  final ForwardGeocodeAddressUseCase forwardGeocodeAddress;

  TechnicianDetailBloc({
    required this.fetchTechnician,
    required this.technicianFavouriteSave,
    required this.checkFavouriteTechnician,
    required this.favouriteUpdateUseCase,
    required this.fetchTechniciansWithDistance,
    required this.fetchPaymentAddresses,
    required this.forwardGeocodeAddress,
  }) : super(TechnicianDetailState.initial()) {
    on<InitialStaffDetailEvent>(_onInitialStaffDetail);
    on<OnPackageSelectedEvent>(_onPackageSelectedEvent);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  List<ServiceEntity> _convertToPackages({required List<TechnicianServiceTypeModel> src}) {
    final results = <ServiceEntity>[];
    for (final e in src) {
      final pkg = e.package?.toEntity();
      if (pkg == null) continue;
      final i = results.indexWhere((x) => (x.id).trim() == (pkg.id).trim());
      if (i == -1) results.add(pkg);
    }
    return results;
  }

  ({List<PackageServiceEntity> services, Map<String, String> map}) _convertToServices({required List<TechnicianServiceTypeModel> src}) {
    final byServiceId = <String, PackageServiceEntity>{};
    final map = <String, String>{};
    for (final e in src) {
      final sModel = e.service;
      final stModel = e.comboPackage;
      final pModel = e.package;
      if (sModel == null || stModel == null || pModel == null) continue;

      final serviceId = (sModel.id ?? '').trim();
      final packageId = (pModel.id ?? '').trim();
      if (serviceId.isEmpty || packageId.isEmpty) continue;

      final existed = byServiceId[serviceId];
      final holder = existed ?? sModel.toEntity();

      final opt = stModel.toEntity();
      final has = holder.options.any((o) => o.id.trim() == opt.id.trim());
      if (!has) holder.options.add(opt);

      byServiceId[serviceId] = holder;
      map[serviceId] = packageId;
    }
    return (services: byServiceId.values.toList(), map: map);
  }

  bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (lat == 0 || lon == 0) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }

  Future<void> _onInitialStaffDetail(InitialStaffDetailEvent event, Emitter<TechnicianDetailState> emit) async {
    try {
      fetchTechnician.setParams(event.id);
      final model = await fetchTechnician.exec();
      final technician = model.technician?.model?.toListEntity() ?? TechnicianEntity.empty();
      final converted = _convertToServices(src: model.technicianServices ?? []);
      final services = converted.services;
      final packages = _convertToPackages(src: model.technicianServices ?? []);
      final map = converted.map;

      checkFavouriteTechnician.setParams(event.id);
      final checkResult = await checkFavouriteTechnician.exec();

      List<ExpertiseTechnicianDistanceEntity> techniciansDistance = [];
      double? curLat;
      double? curLon;
      List<AddressEntity> addresses = const [];
      try {
        addresses = await fetchPaymentAddresses.exec();
        if (addresses.isNotEmpty) {
          final a = addresses.last;
          curLat = a.latitude;
          curLon = a.longitude;
          if (!_isValidCoord(curLat, curLon)) {
            final text = (a.address?.trim().isNotEmpty == true)
                ? a.address!.trim()
                : [
                    if ((a.street ?? '').trim().isNotEmpty) a.street!.trim(),
                    if ((a.ward ?? '').trim().isNotEmpty) a.ward!.trim(),
                    if ((a.district ?? '').trim().isNotEmpty) a.district!.trim(),
                    if ((a.province ?? '').trim().isNotEmpty) a.province!.trim(),
                  ].where((e) => e.isNotEmpty).join(', ');
            if (text.isNotEmpty) {
              final geo = await forwardGeocodeAddress.exec(text);
              curLat = geo?.latitude ?? curLat;
              curLon = geo?.longitude ?? curLon;
            }
          }
        }
        techniciansDistance = await fetchTechniciansWithDistance.exec(
          currentLat: curLat,
          currentLon: curLon,
        );
      } catch (e) {
        LogUtils.e('[TechDetail/Init/Distance] ${e.toString()}');
      }

      emit(state.copyWith(
        technician: technician,
        expertiseId: event.id,
        isInitialLoading: false,
        services: services,
        packages: packages,
        serviceToPackageId: map,
        isFavorite: checkResult.favourites?.isFavourite ?? false,
        isFavoritedInBackend: checkResult.isFavourite,
        favouriteId: checkResult.favourites?.id,
        techniciansDistance: techniciansDistance,
        currentLat: curLat,
        currentLon: curLon,
        addresses: addresses
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
      LogUtils.e('[TechDetail/Init][Error] ${e.toString()}');
    }
  }

  Future<void> _onPackageSelectedEvent(OnPackageSelectedEvent event, Emitter<TechnicianDetailState> emit) async {
    final list = List<PackageServiceEntity>.from(state.services);
    final i = list.indexWhere((e) => e.id.trim() == event.id.trim());
    if (i < 0) {
      LogUtils.d('[TechDetail/Select] not_found serviceId=${event.id}');
      return;
    }
    final selected = [list[i]];
    emit(state.copyWith(selectedPackages: selected));
  }

  Future<void> _onToggleFavorite(ToggleFavoriteEvent event, Emitter<TechnicianDetailState> emit) async {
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
        FavoriteEventBus.I.fire(type: FavouriteType.technician, targetId: id, isFavorite: next);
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
      FavoriteEventBus.I.fire(type: FavouriteType.technician, targetId: id, isFavorite: true);
    } catch (e) {
      LogUtils.e('[TechDetail/Fav][Error] ${e.toString()}');
    }
  }
}
