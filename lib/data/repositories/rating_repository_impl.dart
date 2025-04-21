import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/rating_model.dart';
import 'package:glasses/data/requests/rating_list_request.dart';
import 'package:glasses/data/requests/rating_request.dart';
import 'package:glasses/data/requests/technician_review_feed_back_request.dart';
import 'package:glasses/data/responses/rating_list_response.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/data/models/rating_detail_model.dart';

class RatingRepositoryImpl implements RatingRepository {
  final ApiClient client;

  RatingRepositoryImpl({required this.client});

  @override
  Future<void> submitRating({
    required String content,
    String? monthComboId,
    String? serviceId,
    required int star,
    required String type,
  }) async {
    try {
      final request = RatingRequest(
        star: star,
        content: content,
        monthComboId: monthComboId,
        serviceId: serviceId,
        type: type,
      );

      final response = await client.post(
        ApiEndpoints.ratings,
        data: request.toJson(),
      );

      final ratingResponse = RatingModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to submit rating: $e');
    }
  }

  @override
  Future<RatingListResponse> fetchRatingList(RatingListRequest params) async {
    try {
      Response response = await client.get(
        ApiEndpoints.ratings,
        queryParameters: params.toJson(),
      );
      LogUtils.d("API Response: ${response.data}");
      return RatingListResponse.fromJson(response.data);
    } catch (e) {
      LogUtils.e("Error fetching ratings: ${e.toString()}");
      throw Exception('Failed to fetch ratings: $e');
    }
  }

  @override
  Future<RatingDetailEntity> fetchRatingDetail(String id) async {
    try {
      final response = await client.get(
        '${ApiEndpoints.ratings}/$id',
      );
      final ratingDetail = RatingDetailModel.fromJson(response.data);
      return ratingDetail.toEntity();
    } catch (e) {
      throw Exception('Failed to fetch rating detail: $e');
    }
  }

  @override
  Future<void> submitFeedBack(TechnicianReviewFeedBackRequest params) async {
    try {
      await client.post(
        ApiEndpoints.responses,
        data: params.toJson(),
      );
    } catch (e) {
      throw Exception('Failed to submit rating: $e');
    }
  }
}
