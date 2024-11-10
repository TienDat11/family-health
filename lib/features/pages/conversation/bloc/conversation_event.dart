part of 'conversation_bloc.dart';

sealed class ConversationEvent {}

class Initialize extends ConversationEvent {
  final String conversationId;
  Initialize({required this.conversationId});
}

class SendMessage extends ConversationEvent {
  final String message;
  final String senderId;
  final String conversationId;
  SendMessage({
    required this.senderId,
    required this.conversationId,
    required this.message,
  });
}
