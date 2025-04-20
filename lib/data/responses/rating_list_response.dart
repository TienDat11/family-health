import 'package:glasses/data/models/rating_review_model.dart';

class RatingListResponse {
    final int total;
    final List<RatingReviewModel> data;

    RatingListResponse({
      required this.total,
      required this.data,
    });

    factory RatingListResponse.fromJson(Map<String, dynamic> json) {
      return RatingListResponse(
          total: json['total'] as int,
          data: (json['data'] as List<dynamic>)
                .map((e) => RatingReviewModel.fromJson(e as Map<String, dynamic>))
                .toList(),
      );
    }
}