part of 'chat_bloc.dart';

sealed class ChatEvent extends BaseEvent {}

class OnInitialize extends ChatEvent {}

class OnSearch extends ChatEvent {
  final String keyword;
  OnSearch({required this.keyword});
}

class OnDeleteConversation extends ChatEvent {
  final String conversationId;
  OnDeleteConversation({required this.conversationId});
}
