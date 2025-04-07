abstract class RatingRepository {
  Future<void> submitRating({
    required int star,
    required String content,
    required String? monthComboId,
    required String? serviceId,
    required String type,
  });
}
