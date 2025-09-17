part of 'favorite_bloc.dart';

abstract class FavoriteEvent {}

class FetchFavoriteEvent extends FavoriteEvent {}

class RefreshFavoriteScreenEvent extends FavoriteEvent {
  final FavouriteType? type;
  RefreshFavoriteScreenEvent({this.type});
}
