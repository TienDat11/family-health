import 'package:glasses/data/requests/favourites_fetch_params.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/data/requests/favourites_request.dart';
import 'package:glasses/data/requests/favourites_patch_request.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';

abstract class FavouriteRepository {
  Future<void> orderFavouriteSave(FavouritesRequest request);
  Future<void> updateFavourite(
      String favouriteId, FavouritesPatchRequest request);
  Future<FavouriteCheckEntity> checkFavouritePackage(
      CheckFavouriteParams params);
  Future<List<FavouriteEntity>> fetchFavouriteUser(FavoriteFetchParams params);
}
