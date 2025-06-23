import 'package:glasses/domain/enums/favorite_type.dart';

class FavoriteFetchParams {
  final String userId;
  final FavouriteType type;

  FavoriteFetchParams({required this.userId, required this.type});
}