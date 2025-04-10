import 'package:glasses/data/responses/service_combo_detail_rating_count_response.dart';

abstract class ServiceComboDetailRatingCountRepository {
  Future<ServiceComboDetailRatingCountResponse> getRatingCountByStar({
    String? packageId,
    String? monthComboId,
    String? star,
    String? search,
  });
}
