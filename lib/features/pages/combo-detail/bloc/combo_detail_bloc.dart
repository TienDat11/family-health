import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/data/requests/service_combo_detail_rating_count_request.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/service_combo_detail_rating_count_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/service_combo_detail_rating_count_usecase.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/domain/usecases/order_favourite_save_usecase.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';

part 'combo_detail_event.dart';
part 'combo_detail_state.dart';

class ComboDetailBloc extends BaseBloc<ComboDetailEvent, ComboDetailState> {
  final FetchComboDetailUseCase fetchCombo;
  final ServiceComboDetailRatingCountUseCase getRatingCountByStar;
  final MonthComboFavouriteSaveUsecase monthComboFavouriteSave;
  final CheckFavouriteComboUseCase checkFavouritePackage;
  final FavouriteUpdateUseCase favouriteUpdateUseCase;

  ComboDetailBloc({
    required this.fetchCombo,
    required this.getRatingCountByStar,
    required this.monthComboFavouriteSave,
    required this.checkFavouritePackage,
    required this.favouriteUpdateUseCase,
  }) : super(ComboDetailState.initialize()) {
    on<FetchComboDetailEvent>(_fetchServiceDetail);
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
    FetchComboDetailEvent event,
    Emitter<ComboDetailState> emit,
  ) async {
    try {
      fetchCombo.setParams(event.id);
      ComboEntity entity = await fetchCombo.exec();

      getRatingCountByStar.setParams(
        ServiceComboDetailRatingCountRequest(
          monthComboId: entity.id,
        ),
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
      } catch (e) {}

      emit(state.copyWith(
        entity: entity,
        isInitialLoading: false,
        selectedPackage: entity.packages.firstOrNull,
        ratingCounts: ratingResult.data,
        isFavorite: isFavorite,
        isFavoritedInBackend: isFavoritedInBackend,
        favouriteId: favouriteId,
      ));
    } catch (e) {
      emit(state.copyWith(isInitialLoading: false));
    }
  }

  FutureOr<void> _onSelectedPackage(
    SelectedPackageEvent event,
    Emitter<ComboDetailState> emit,
  ) {
    emit(state.copyWith(selectedPackage: event.entity));
  }

  FutureOr<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<ComboDetailState> emit,
  ) async {
    try {
      if (state.favouriteId != null) {
        favouriteUpdateUseCase.setParams(FavouriteUpdateParams(
          favouriteId: state.favouriteId!,
          type: FavouriteType.comboPackage,
          targetId: event.comboId,
          isFavorite: !state.isFavorite,
        ));
        await favouriteUpdateUseCase.exec();
        emit(state.copyWith(
          isFavorite: !state.isFavorite,
          isFavoritedInBackend: true,
        ));
        FavoriteEventBus.I.fire(
            type: FavouriteType.comboPackage,
            targetId: event.comboId,
            isFavorite: !state.isFavorite);
        return;
      }

      monthComboFavouriteSave.setParams(event.comboId);
      await monthComboFavouriteSave.exec();

      checkFavouritePackage.setParams(event.comboId);
      final favouriteCheck = await checkFavouritePackage.exec();

      emit(state.copyWith(
        isFavorite: true,
        isFavoritedInBackend: true,
        favouriteId: favouriteCheck.favourites?.id,
      ));
      FavoriteEventBus.I.fire(
          type: FavouriteType.comboPackage,
          targetId: event.comboId,
          isFavorite: true);
    } catch (e) {}
  }
}
