class ChatListItemEntity {
  final String id;
  final String senderName;
  final String message;
  final DateTime time;
  final bool isRead;
  final bool isOnline;
  final String profileImageUrl;

  ChatListItemEntity({
    required this.id,
    required this.senderName,
    required this.message,
    required this.time,
    this.isRead = false,
    this.isOnline = false,
    required this.profileImageUrl,
  });
}
