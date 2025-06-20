import 'package:glasses/data/requests/favourite_request.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';

abstract class FavouriteRepository {
  Future<void> orderFavouriteSave(FavouriteRequest request);
  Future<FavouriteCheckEntity> checkFavouritePackage(CheckFavouriteParams params);
  Future<List<FavouriteEntity>> fetchFavouriteUser(String userId);
}
