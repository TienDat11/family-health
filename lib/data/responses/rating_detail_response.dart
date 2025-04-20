import 'package:glasses/data/models/rating_detail_model.dart';

class RatingDetailResponse {
  final RatingDetailModel ratingDetail;

  RatingDetailResponse({required this.ratingDetail});

  factory RatingDetailResponse.fromJson(Map<String, dynamic> json) {
    return RatingDetailResponse(
      ratingDetail: RatingDetailModel.fromJson(json),
    );
  }
}
