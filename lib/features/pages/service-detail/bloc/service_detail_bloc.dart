import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/requests/service_combo_detail_rating_count_request.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/promotion_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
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
  final FavouriteUpdateUseCase favouriteUpdateUseCase;
  final FetchPaymentAddressUseCase fetchPaymentAddresses;

  ServiceDetailBloc({
    required this.fetchPackage,
    required this.getRatingCountByStar,
    required this.orderFavouriteSave,
    required this.checkFavouritePackage,
    required this.getPromotions,
    required this.favouriteUpdateUseCase,
    required this.fetchPaymentAddresses,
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
    try {
      fetchPackage.setParams(event.id);
      final ServiceEntity entity = await fetchPackage.exec();

      getRatingCountByStar.setParams(
        ServiceComboDetailRatingCountRequest(packageId: entity.id),
      );
      final ratingResult = await getRatingCountByStar.exec();

      bool isFavorite = false;
      bool isFavoritedInBackend = false;
      String? favouriteId;

      try {
        checkFavouritePackage.setParams(event.id);
        final favouriteCheck = await checkFavouritePackage.exec();
        isFavoritedInBackend = favouriteCheck.isFavourite;
        isFavorite = favouriteCheck.favourites?.isFavourite ?? false;
        favouriteId = favouriteCheck.favourites?.id;
      } catch (_) {}

      List<PromotionEntity> promotions = [];
      try {
        getPromotions.setParams(GetPromotionsParams(packageId: event.id));
        promotions = await getPromotions.exec();
      } catch (_) {}

      List<AddressEntity> addresses = const [];
      try {
        addresses = await fetchPaymentAddresses.exec();
      } catch (_) {}

      emit(state.copyWith(
        entity: entity,
        ratingCounts: ratingResult.data,
        isInitialLoading: false,
        isFavorite: isFavorite,
        isFavoritedInBackend: isFavoritedInBackend,
        promotions: promotions,
        favouriteId: favouriteId,
        addresses: addresses,
      ));
    } catch (_) {
      emit(state.copyWith(isInitialLoading: false));
    }
  }

  void _onSelectedPackage(
    SelectedPackageEvent event,
    Emitter<ServiceDetailState> emit,
  ) {
    final String? currentId = state.selectedPackages.isNotEmpty
        ? state.selectedPackages.first.id
        : null;

    if (currentId == event.id) {
      emit(state.copyWith(selectedPackages: const []));
      return;
    }

    final list = state.entity?.packages ?? const <PackageServiceEntity>[];
    PackageServiceEntity? picked;
    for (final p in list) {
      if (p.id == event.id) {
        picked = p;
        break;
      }
    }
    emit(
      state.copyWith(
        selectedPackages:
            picked != null ? <PackageServiceEntity>[picked] : const [],
      ),
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<ServiceDetailState> emit,
  ) async {
    try {
      if (state.isFavoritedInBackend && state.favouriteId != null) {
        final next = !state.isFavorite;
        favouriteUpdateUseCase.setParams(FavouriteUpdateParams(
          favouriteId: state.favouriteId!,
          type: FavouriteType.singlePackage,
          targetId: event.packageId,
          isFavorite: next,
        ));
        await favouriteUpdateUseCase.exec();
        emit(state.copyWith(isFavorite: next));
        FavoriteEventBus.I.fire(
          type: FavouriteType.singlePackage,
          targetId: event.packageId,
          isFavorite: next,
        );
        return;
      }

      orderFavouriteSave.setParams(event.packageId);
      await orderFavouriteSave.exec();

      checkFavouritePackage.setParams(event.packageId);
      final checked = await checkFavouritePackage.exec();

      emit(state.copyWith(
        isFavorite: true,
        isFavoritedInBackend: true,
        favouriteId: checked.favourites?.id,
      ));
      FavoriteEventBus.I.fire(
        type: FavouriteType.singlePackage,
        targetId: event.packageId,
        isFavorite: true,
      );
    } catch (e) {
      LogUtils.e("msg: ${e.toString()}");
    }
  }
}
