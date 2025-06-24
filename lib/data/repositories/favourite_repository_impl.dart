import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/favourites_details_model.dart';
import 'package:glasses/data/requests/favourites_fetch_params.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/data/requests/favourites_request.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class FavouriteRepositoryImpl extends FavouriteRepository {
  final ApiClient client;

  FavouriteRepositoryImpl({required this.client});

  @override
  Future<void> orderFavouriteSave(FavouritesRequest request) async {
    LogUtils.d(
        "Đã vào đây tôi sẽ xem request ra sao ${request.userId},packageId: ${request.packageId}, ${request.type}, comboId: ${request.monthComboId},technicianId: ${request.expertiseTechnicianId}");
    await client.post(ApiEndpoints.favourites, data: request.toJson());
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
    FavouriteCheckEntity isCheck =
        FavoriteResponse.fromJson(response.data).toCheckEntity();
    return isCheck;
  }

  @override
  Future<List<FavouriteEntity>> fetchFavouriteUser(FavoriteFetchParams params) async {
    Response response =
        await client.get('${ApiEndpoints.favourites}?type=${params.type.label}&userid=${params.userId}');
    
    LogUtils.d('FetchFavouriteUser response data: ${response.data}');
    
    try {
      List<FavouriteEntity> data =
          FavoriteResponse.fromJson(response.data).toEntities();
      LogUtils.d('FetchFavouriteUser parsed data length: ${data.length}');
      return data;
    } catch (e, stackTrace) {
      LogUtils.d('FetchFavouriteUser parse error: $e');
      LogUtils.d('FetchFavouriteUser stack trace: $stackTrace');
      rethrow;
    }
  }
}
