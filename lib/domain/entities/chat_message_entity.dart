enum MessageType { text, image }

class ChatMessageEntity {
  final String id;
  final String senderName;
  final String message;
  final MessageType messageType;
  final DateTime time;
  final bool isRead;
  final bool isOnline;
  final String profileImageUrl;
  final List<String>? imageUrls;

  const ChatMessageEntity({
    required this.id,
    required this.senderName,
    required this.message,
    required this.messageType,
    required this.time,
    required this.isRead,
    required this.isOnline,
    required this.profileImageUrl,
    this.imageUrls,
  });
}
