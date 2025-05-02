class RatingRequest {
  final int star;
  final String content;
  final String orderId;

  RatingRequest({
    required this.star,
    required this.content,
    required this.orderId,
  });

  Map<String, dynamic> toJson() {
    return {
      "star": star,
      "content": content,
      "orderId": orderId
    };
  }
}
