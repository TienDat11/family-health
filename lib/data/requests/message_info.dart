class MessageInfo {
  final String senderId;
  final String conversationId;
  final String message;

  const MessageInfo({
    required this.senderId,
    required this.conversationId,
    required this.message,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'senderId': senderId,
      'conversationId': conversationId,
      'message': message,
    };
  }
}
