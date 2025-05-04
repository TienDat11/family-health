class TechnicianReviewFeedBackRequest {
  final String ratingId;
  final String content;

  TechnicianReviewFeedBackRequest({
    required this.ratingId,
    required this.content,
  });

  Map<String, dynamic> toJson() {
    return {
      "ratingId": ratingId,
      "content": content,
    };
  }
}