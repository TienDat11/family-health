part of 'chat_bloc.dart';

class ChatState extends BaseBlocState {
  final List<ChatListItemEntity> chatList;

  ChatState({
    required this.chatList,
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
  });

  ChatState copyWith({
    List<ChatListItemEntity>? chatList,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ChatState(
      chatList: chatList ?? this.chatList,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class InitialState extends ChatState {
  InitialState({
    super.chatList = const [],
    super.isInitialLoading = true,
  });
}
