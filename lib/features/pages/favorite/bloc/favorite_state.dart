part of 'favorite_bloc.dart';

class FavoriteState {
  final bool isInitialLoading;
  final String? errorMessage;
  final List<FavouriteEntity> favorites;
  final List<FavouriteEntity> favoriteTechnicians;
  final List<FavouriteEntity> fetchFavouriteCombo;

  FavoriteState({
    this.isInitialLoading = false,
    this.errorMessage,
    this.favorites = const [],
    this.favoriteTechnicians = const [],
    this.fetchFavouriteCombo = const [],
  });

  FavoriteState copyWith({
    bool? isInitialLoading,
    String? errorMessage,
    List<FavouriteEntity>? favorites,
    List<FavouriteEntity>? favoriteTechnicians,
    List<FavouriteEntity>? fetchFavouriteCombo,
  }) {
    return FavoriteState(
        isInitialLoading: isInitialLoading ?? this.isInitialLoading,
        errorMessage: errorMessage ?? this.errorMessage,
        favorites: favorites ?? this.favorites,
        favoriteTechnicians: favoriteTechnicians ?? this.favoriteTechnicians,
        fetchFavouriteCombo: fetchFavouriteCombo ?? this.fetchFavouriteCombo);
  }
}
