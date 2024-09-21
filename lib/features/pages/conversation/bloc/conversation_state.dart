part of 'conversation_bloc.dart';

class ConversationState extends BaseBlocState {
  final List<ChatMessageEntity> messages;
  ConversationState({
    required this.messages,
    super.isInitialLoading,
    super.isLoading,
    super.errorMessage,
  });

  ConversationState copyWith({
    List<ChatMessageEntity>? messages,
    bool? isInitialLoading,
    bool? isLoading,
    String? errorMessage,
  }) {
    return ConversationState(
      messages: messages ?? this.messages,
      isInitialLoading: isInitialLoading ?? this.isInitialLoading,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class InitialState extends ConversationState {
  InitialState({super.messages = const []});
}
