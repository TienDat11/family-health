class ChatListItemEntity {
  final String id;
  final String status;
  final List<ChatUserEntity> users;
  final DateTime updatedAt;

  ChatListItemEntity({
    required this.id,
    required this.status,
    this.users = const [],
    required this.updatedAt,
  });
}

class ChatUserEntity {
  final String id;
  final String fullName;
  final String username;
  final String? avatar;

  ChatUserEntity({
    required this.id,
    required this.fullName,
    required this.username,
    this.avatar,
  });
}
