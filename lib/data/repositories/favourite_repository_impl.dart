import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/favourites_details_model.dart';
import 'package:glasses/data/requests/favourites_fetch_params.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/data/requests/favourites_request.dart';
import 'package:glasses/data/requests/favourites_patch_request.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class FavouriteRepositoryImpl extends FavouriteRepository {
  final ApiClient client;

  FavouriteRepositoryImpl({required this.client});

  @override
  Future<void> orderFavouriteSave(FavouritesRequest request) async {
    await client.post(ApiEndpoints.favourites, data: request.toJson());
  }

  @override
  Future<void> updateFavourite(
      String favouriteId, FavouritesPatchRequest request) async {
    await client.patch("${ApiEndpoints.favourites}/$favouriteId",
        data: request.toJson());
  }

  @override
  Future<FavouriteCheckEntity> checkFavouritePackage(
      CheckFavouriteParams params) async {
    Response response;
    if (params.packageId != null) {
      response = await client.get(
          '${ApiEndpoints.favourites}?type=${params.type.label}&userid=${params.userId}&packageId=${params.packageId}');
    } else if (params.expertiseTechnicianId != null) {
      response = await client.get(
          '${ApiEndpoints.favourites}?type=${params.type.label}&userid=${params.userId}&expertiseTechnicianId=${params.expertiseTechnicianId}');
    } else {
      response = await client.get(
          '${ApiEndpoints.favourites}?type=${params.type.label}&userid=${params.userId}&monthComboId=${params.monthComboId}');
    }
    return FavoriteResponse.fromJson(response.data).toCheckEntity();
  }

  @override
  Future<List<FavouriteEntity>> fetchFavouriteUser(
      FavoriteFetchParams params) async {
    final response = await client.get(
        '${ApiEndpoints.favourites}?type=${params.type.label}&userid=${params.userId}');
    final data = FavoriteResponse.fromJson(response.data).toEntities();
    return data;
  }
}
