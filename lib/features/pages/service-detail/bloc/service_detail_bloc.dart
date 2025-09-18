import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/requests/service_combo_detail_rating_count_request.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/promotion_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/service_combo_detail_rating_count_usecase.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/domain/usecases/order_favourite_save_usecase.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/usecases/get_promotion_usecases.dart';
import 'package:glasses/data/requests/get_promotion_params.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'service_detail_event.dart';
part 'service_detail_state.dart';

class ServiceDetailBloc
    extends BaseBloc<ServiceDetailEvent, ServiceDetailState> {
  final FetchPackageDetailUseCase fetchPackage;
  final ServiceComboDetailRatingCountUseCase getRatingCountByStar;
  final OrderFavouriteSaveUsecase orderFavouriteSave;
  final CheckFavouritePackageUseCase checkFavouritePackage;
  final GetPromotionsUseCase getPromotions;

  ServiceDetailBloc({
    required this.fetchPackage,
    required this.getRatingCountByStar,
    required this.orderFavouriteSave,
    required this.checkFavouritePackage,
    required this.getPromotions,
  }) : super(ServiceDetailState.initialize()) {
    on<FetchServiceDetailEvent>(_fetchServiceDetail);
    on<SelectedPackageEvent>(_onSelectedPackage);
    on<UpdateStarFilterEvent>((event, emit) {
      emit(state.copyWith(selectedStarFilter: event.starFilter));
    });
    on<ToggleExpandedEvent>((event, emit) {
      emit(state.copyWith(isExpanded: event.isExpanded));
    });
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  FutureOr<void> _fetchServiceDetail(
    FetchServiceDetailEvent event,
    Emitter<ServiceDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchPackage.setParams(event.id);
      ServiceEntity entity = await fetchPackage.exec();

      getRatingCountByStar.setParams(
        ServiceComboDetailRatingCountRequest(
          packageId: entity.id,
        ),
      );
      final ratingResult = await getRatingCountByStar.exec();

      bool isFavorite = false;
      bool isFavoritedInBackend = false;

      try {
        checkFavouritePackage.setParams(event.id);
        final favouriteCheck = await checkFavouritePackage.exec();
        isFavoritedInBackend = favouriteCheck.isFavourite;

        isFavorite = favouriteCheck.favourites?.isFavourite ?? false;
      } catch (e) {
        LogUtils.e('Error checking favourite status: ${e.toString()}');
      }

      // Fetch promotions
      List<PromotionEntity> promotions = [];
      try {
        getPromotions.setParams(GetPromotionsParams(packageId: event.id));
        promotions = await getPromotions.exec();
      } catch (e) {
        LogUtils.e('Error fetching promotions: ${e.toString()}');
      }

      emit(state.copyWith(
        entity: entity,
        ratingCounts: ratingResult.data,
        isInitialLoading: false,
        isFavorite: isFavorite,
        isFavoritedInBackend: isFavoritedInBackend,
        promotions: promotions,
      ));
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
    }
    LogUtils.methodOut();
  }

  FutureOr<void> _onSelectedPackage(
    SelectedPackageEvent event,
    Emitter<ServiceDetailState> emit,
  ) {
    LogUtils.methodIn();
    List<PackageServiceEntity> selectedPackages =
        List.from(state.selectedPackages);
    List<PackageServiceEntity>? packages = state.entity?.packages;
    if (selectedPackages.map((e) => e.id).contains(event.id)) {
      selectedPackages.removeWhere((e) => e.id == event.id);
    } else {
      PackageServiceEntity? entity =
          packages?.firstWhere((e) => e.id == event.id);
      if (entity != null) {
        selectedPackages.add(entity);
      }
    }
    emit(state.copyWith(selectedPackages: selectedPackages));
    LogUtils.methodOut();
  }

  FutureOr<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<ServiceDetailState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      if (state.isFavoritedInBackend) {
        emit(state.copyWith(isFavorite: false));
        return;
      }

      orderFavouriteSave.setParams(event.packageId);
      await orderFavouriteSave.exec();
      FavoriteEventBus.I.fire(type: FavouriteType.singlePackage);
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
