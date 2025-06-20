part of 'favorite_bloc.dart';

class FavoriteState {
  final bool isInitialLoading;
  final String? errorMessage;
  final List<FavouriteEntity> favorites;

  FavoriteState({
    this.isInitialLoading = false,
    this.errorMessage,
    this.favorites = const [],
  });

  FavoriteState copyWith({
    bool? isInitialLoading,
    String? errorMessage,
    List<FavouriteEntity>? favorites,
  }) {
    return FavoriteState(
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      errorMessage: errorMessage ?? this.errorMessage,
      favorites: favorites ?? this.favorites,
    );
  }
} 