class RatingResponse {
  final bool success;
  final String? message;

  RatingResponse({
    required this.success,
    this.message,
  });

  factory RatingResponse.fromJson(Map<String, dynamic> json) {
    return RatingResponse(
      success: json['success'] ?? false,
      message: json['message'],
    );
  }
}
