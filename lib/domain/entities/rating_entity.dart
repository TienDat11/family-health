class RatingEntity {
  final int star;
  final String content;
  late  String? monthComboId;
  late  String? serviceId;
  final String type;

  RatingEntity({
    required this.star,
    required this.content,
    this.monthComboId,
    this.serviceId,
    required this.type,
  });
}
