part of 'chat_bloc.dart';

sealed class ChatEvent extends BaseEvent {}

class OnInitialize extends ChatEvent {}

class OnSearch extends ChatEvent {
  final String keyword;
  OnSearch({required this.keyword});
}

class OnDeleteRoom extends ChatEvent {
  final String roomId;
  OnDeleteRoom({required this.roomId});
}
