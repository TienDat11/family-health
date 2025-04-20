import 'package:uuid/uuid.dart';

class RatingEntity {
  final String id;
  final DateTime date;
  final String monthComboId;
  final int star;
  final String content;
  final ClientEntity client;
  final String responseStatus;

  RatingEntity({
    required this.id,
    required this.date,
    required this.monthComboId,
    required this.star,
    required this.content,
    required this.client,
    required this.responseStatus,
  });

  factory RatingEntity.mockup() {
    return RatingEntity(
      id: const Uuid().v4(),
      date: DateTime.now(),
      monthComboId: const Uuid().v4(),
      star: 5,
      content: 'Great service! I’m really satisfied with the experience.',
      client: ClientEntity.mockup(),
      responseStatus: 'responded',
    );
  }
}

class ClientEntity {
  final String id;
  final String username;
  final String avatar;
  final String email;
  final String phone;
  final String? gender;
  final String? country;

  ClientEntity({
    required this.id,
    required this.username,
    required this.avatar,
    required this.email,
    required this.phone,
    this.gender,
    this.country,
  });

  factory ClientEntity.mockup() {
    return ClientEntity(
      id: const Uuid().v4(),
      username: 'john_doe',
      avatar: 'https://example.com/avatar.jpg',
      email: 'john@example.com',
      phone: '0123456789',
    );
  }
}
