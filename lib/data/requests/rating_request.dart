class RatingRequest {
  final int star;
  final String content;
  final String? monthComboId;
  final String? serviceId;
  final String type;

  RatingRequest({
    required this.star,
    required this.content,
    this.monthComboId,
    this.serviceId,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      "star": star,
      "content": content,
      "monthComboId": monthComboId,
      "serviceId": serviceId,
      "type": type,
    };
  }
}
