import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/core/base_bloc.dart';
import 'package:glasses/core/base_event.dart';
import 'package:glasses/core/base_state.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/domain/usecases/chat_usecase.dart';
import 'package:glasses/shared/utils/log_utils.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends BaseBloc<ChatEvent, ChatState> {
  final FetchChatListUseCase fetchChatListUseCase;
  final DeleteConversationUseCase deleteConversationUseCase;
  final SearchConversationUseCase searchConversationUseCase;

  ChatBloc({
    required this.fetchChatListUseCase,
    required this.deleteConversationUseCase,
    required this.searchConversationUseCase,
  }) : super(InitialState()) {
    on<OnInitialize>(_onInitialize);
    on<OnDeleteRoom>(_onDeleteConversation);
    on<OnSearch>(_onSearch);
  }

  Future<void> _onInitialize(
    OnInitialize event,
    Emitter<ChatState> emit,
  ) async {
    LogUtils.methodIn();
    List<ChatListItemEntity> chatList = [];
    try {
      chatList = await fetchChatListUseCase.exec();
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(chatList: chatList, isInitialLoading: false));
    LogUtils.methodOut();
  }

  Future<void> _onDeleteConversation(
    OnDeleteRoom event,
    Emitter<ChatState> emit,
  ) async {
    LogUtils.methodIn();
    emit(state.copyWith(isLoading: true));
    try {
      // Delete conversation
      deleteConversationUseCase.setParams(event.roomId);
      await deleteConversationUseCase.exec();
      // Get new conversation
      List<ChatListItemEntity> chatList = List.from(state.chatList);
      chatList = await fetchChatListUseCase.exec();
      emit(state.copyWith(chatList: chatList));
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    emit(state.copyWith(isLoading: false));
    LogUtils.methodOut();
  }

  Future<void> _onSearch(
    OnSearch event,
    Emitter<ChatState> emit,
  ) async {
    LogUtils.methodIn();
    try {
      searchConversationUseCase.setParams(event.keyword);
      await searchConversationUseCase.exec();
    } on Exception catch (e) {
      LogUtils.e(e.toString());
    }
    LogUtils.methodOut();
  }
}
