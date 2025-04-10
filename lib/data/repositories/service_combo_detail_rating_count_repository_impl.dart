import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/service_combo_detail_rating_count_model.dart';
import 'package:glasses/data/responses/service_combo_detail_rating_count_response.dart';
import 'package:glasses/domain/repositories/service_combo_detail_rating_count_repository.dart';

class ServiceComboDetailRatingCountRepositoryImpl implements ServiceComboDetailRatingCountRepository {
  final ApiClient client;

  ServiceComboDetailRatingCountRepositoryImpl({required this.client});

  @override
  Future<ServiceComboDetailRatingCountResponse> getRatingCountByStar({
    String? packageId,
    String? monthComboId,
    String? star,
    String? search,
}) async {
    try {
      String endpoint = ApiEndpoints.ratingCountByStar(
          packageId: packageId,
          monthComboId: monthComboId
      );

      Map<String, dynamic> queryParams = {};
      if (star != null) queryParams['star'] = star;
      if (search != null) queryParams['search'] = search;

      final response = await client.get(
          endpoint,
          queryParameters: queryParams.isNotEmpty ? queryParams : null
      );

      final responseModel = ServiceComboDetailRatingCountResponseModel.fromJson(response.data);

      return responseModel.toEntity();
    } catch(e) {
      throw Exception("Không thể lấy dữ liệu đánh giá: ${e.toString()}");
    }
  }
}