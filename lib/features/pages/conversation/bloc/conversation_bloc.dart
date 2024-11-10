import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/data/requests/message_info.dart';
import 'package:glasses/domain/entities/chat_message_entity.dart';
import 'package:glasses/domain/usecases/chat_usecase.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'conversation_event.dart';
part 'conversation_state.dart';

class ConversationBloc extends Bloc<ConversationEvent, ConversationState> {
  final SendMessageUseCase sendMessageUseCase;
  final FetchConversationUseCase fetchConversationUseCase;

  ConversationBloc({
    required this.sendMessageUseCase,
    required this.fetchConversationUseCase,
  }) : super(InitialState()) {
    on<Initialize>(_initialize);
    on<SendMessage>(_sendMessage);
  }

  Future<void> _initialize(
    Initialize event,
    Emitter<ConversationState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      fetchConversationUseCase.setParams(event.conversationId);
      final messages = await fetchConversationUseCase.exec();
      emit(state.copyWith(messages: messages));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }

  Future<void> _sendMessage(
    SendMessage event,
    Emitter<ConversationState> emit,
  ) async {
    LogUtils.methodIn();
    try {} on Exception catch (e) {
      sendMessageUseCase.setParams(MessageInfo(
        senderId: event.senderId,
        conversationId: event.conversationId,
        message: event.message,
      ));
      sendMessageUseCase.exec();
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
