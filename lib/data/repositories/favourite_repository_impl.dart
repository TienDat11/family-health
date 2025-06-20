import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/favourites_details_model.dart';
import 'package:glasses/data/requests/favourite_request.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class FavouriteRepositoryImpl extends FavouriteRepository {
  final ApiClient client;

  FavouriteRepositoryImpl({required this.client});

  @override
  Future<void> orderFavouriteSave(FavouriteRequest request) async {
    LogUtils.d(
        "Đã vào đây tôi sẽ xem request ra sao ${request.userId}, ${request.packageId}, ${request.packageId}");
    await client.post(ApiEndpoints.favourites, data: request.toJson());
  }

  @override
  Future<FavouriteCheckEntity> checkFavouritePackage(
      CheckFavouriteParams params) async {
    Response response = await client.get(
        '${ApiEndpoints.favourites}?userid=${params.userId}?packageId=${params.packageId}');
    FavouriteCheckEntity isCheck =
        FavoriteResponse.fromJson(response.data).toCheckEntity();
    return isCheck;
  }

  @override
  Future<List<FavouriteEntity>> fetchFavouriteUser(String userId) async {
    Response response =
        await client.get('${ApiEndpoints.favourites}?userid=$userId');
    List<FavouriteEntity> data =
        FavoriteResponse.fromJson(response.data).toEntities();
    return data;
  }
}
