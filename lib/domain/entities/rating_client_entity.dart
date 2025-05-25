class RatingEntity {
  final String id;
  final DateTime date;
  final String monthComboId;
  final int star;
  final String content;
  ClientEntity? client;
  final String responseStatus;

  RatingEntity({
    required this.id,
    required this.date,
    required this.monthComboId,
    required this.star,
    required this.content,
    this.client,
    required this.responseStatus,
  });
}

class ClientEntity {
  final String id;
  final String username;
  final String? avatar;
  final String email;
  final String phone;
  final String? gender;
  final String? country;

  ClientEntity({
    required this.id,
    required this.username,
    this.avatar,
    required this.email,
    required this.phone,
    this.gender,
    this.country,
  });
}
