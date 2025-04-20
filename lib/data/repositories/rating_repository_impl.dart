import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/rating_model.dart';
import 'package:glasses/data/requests/rating_request.dart';
import 'package:glasses/data/responses/rating_response.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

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
}