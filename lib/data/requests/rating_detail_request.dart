class RatingDetailRequest {
  final String id;

  RatingDetailRequest({required this.id});

  Map<String, dynamic> toJson() {
    return {
      'id': id,
    };
  }
}
