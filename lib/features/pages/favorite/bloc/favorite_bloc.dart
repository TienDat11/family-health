import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final FetchFavouriteUserUseCase fetchFavouriteUserUseCase;
  final FetchFavouriteTechnicianUseCase fetchFavouriteTechnicianUseCase;
  final FetchFavouriteComboUseCase fetchFavouriteComboUseCase;

  FavoriteBloc({
    required this.fetchFavouriteUserUseCase,
    required this.fetchFavouriteTechnicianUseCase,
    required this.fetchFavouriteComboUseCase,
  }) : super(FavoriteState(isInitialLoading: true)) {
    on<FetchFavoriteEvent>(_onFetchFavorite);
  }

  Future<void> _onFetchFavorite(
      FetchFavoriteEvent event, Emitter<FavoriteState> emit) async {
    emit(state.copyWith(isInitialLoading: true, errorMessage: null));
    try {
      final List<List<FavouriteEntity>> results = await Future.wait([
        fetchFavouriteUserUseCase.exec(),
        fetchFavouriteTechnicianUseCase.exec(),
        fetchFavouriteComboUseCase.exec(),
      ]);
      final List<FavouriteEntity> singlePackageFavorites = results[0];
      final List<FavouriteEntity> technicianFavorites = results[1];
      final List<FavouriteEntity> comboFavorites = results[2];
      emit(state.copyWith(
        isInitialLoading: false,
        favorites: singlePackageFavorites,
        favoriteTechnicians: technicianFavorites,
        fetchFavouriteCombo: comboFavorites
      ));
    } catch (e) {
      LogUtils.d('FavoriteBloc: error=$e');
      emit(state.copyWith(isInitialLoading: false, errorMessage: e.toString()));
    }
  }
}
