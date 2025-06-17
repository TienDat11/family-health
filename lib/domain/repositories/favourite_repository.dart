import 'package:glasses/data/requests/favourite_request.dart';

abstract class FavouriteRepository {
  Future<void> orderFavouriteSave(FavouriteRequest request);
}
