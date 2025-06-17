import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/requests/favourite_request.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class FavouriteRepositoryImpl extends FavouriteRepository {
  final ApiClient client;

  FavouriteRepositoryImpl({required this.client});

  @override
  Future<void> orderFavouriteSave(FavouriteRequest request) async {
    LogUtils.d("Đã vào đây tôi sẽ xem request ra sao ${request.userId}, ${request.packageId}, ${request.packageId}");
    await client.post(ApiEndpoints.favourites, data: request.toJson());
  }
}
