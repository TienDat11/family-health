import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/event_bus.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FetchFavouriteUserUseCase fetchFavouriteUserUseCase;
  final FetchFavouriteTechnicianUseCase fetchFavouriteTechnicianUseCase;
  final FetchFavouriteComboUseCase fetchFavouriteComboUseCase;

  late final StreamSubscription _favSub;

  FavoriteBloc({
    required this.fetchFavouriteUserUseCase,
    required this.fetchFavouriteTechnicianUseCase,
    required this.fetchFavouriteComboUseCase,
  }) : super(FavoriteState(isInitialLoading: true)) {
    on<FetchFavoriteEvent>(_onFetchFavorite);

    on<RefreshFavoriteScreenEvent>(_onRefreshFavoriteScreen);

    _favSub = FavoriteEventBus.I.stream.listen((e) {
      add(RefreshFavoriteScreenEvent(type: e.type));
    });
  }

  Future<void> _onFetchFavorite(
      FetchFavoriteEvent event,
      Emitter<FavoriteState> emit,
      ) async {
    emit(state.copyWith(isInitialLoading: true, errorMessage: null));
    try {
      final results = await Future.wait<List<FavouriteEntity>>([
        fetchFavouriteUserUseCase.exec(),
        fetchFavouriteTechnicianUseCase.exec(),
        fetchFavouriteComboUseCase.exec(),
      ]);

      emit(state.copyWith(
        isInitialLoading: false,
        favorites: results[0],
        favoriteTechnicians: results[1],
        fetchFavouriteCombo: results[2],
      ));
    } catch (e) {
      LogUtils.d('FavoriteBloc: error=$e');
      emit(state.copyWith(isInitialLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onRefreshFavoriteScreen(
      RefreshFavoriteScreenEvent event,
      Emitter<FavoriteState> emit,
      ) async {
    try {
      switch (event.type) {
        case FavouriteType.singlePackage:
          final services = await fetchFavouriteUserUseCase.exec();
          emit(state.copyWith(favorites: services));
          break;

        case FavouriteType.technician:
          final techs = await fetchFavouriteTechnicianUseCase.exec();
          emit(state.copyWith(favoriteTechnicians: techs));
          break;

        case FavouriteType.comboPackage:
          final combos = await fetchFavouriteComboUseCase.exec();
          emit(state.copyWith(fetchFavouriteCombo: combos));
          break;

        case null:
          add(FetchFavoriteEvent());
          break;
      }
    } catch (e) {
      LogUtils.d('RefreshFavoriteScreenEvent error=$e');
    }
  }

  @override
  Future<void> close() {
    _favSub.cancel();
    return super.close();
  }
}
