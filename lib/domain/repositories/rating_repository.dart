import 'package:glasses/data/requests/rating_list_request.dart';
import 'package:glasses/data/requests/technician_review_feed_back_request.dart';
import 'package:glasses/data/responses/rating_list_response.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';

abstract class RatingRepository {
  Future<void> submitRating({
    required int star,
    required String content,
    required String? monthComboId,
    required String? serviceId,
    required String type,
  });
  Future<RatingListResponse> fetchRatingList(RatingListRequest params);
  Future<RatingDetailEntity> fetchRatingDetail(String id);
  Future<void> submitFeedBack(TechnicianReviewFeedBackRequest params);
}
