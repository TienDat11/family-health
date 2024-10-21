import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/chat_list_item_model.dart';
import 'package:glasses/data/models/chat_message_model.dart';
import 'package:glasses/data/requests/message_info.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/domain/entities/chat_message_entity.dart';
import 'package:glasses/domain/repositories/chat_repository.dart';

class FetchChatListUseCase extends UseCase<List<ChatListItemEntity>> {
  final ChatRepository repository;
  FetchChatListUseCase({required this.repository});

  @override
  Future<List<ChatListItemEntity>> exec() async {
    final result = await repository.fetchChatList();
    return result.items.map((e) => e.toEntity()).toList();
  }
}

class DeleteConversationUseCase extends UseCaseParams<void, String> {
  final ChatRepository repository;
  late String id;

  DeleteConversationUseCase({required this.repository});

  @override
  Future<void> exec() async {
    return repository.deleteConversation(id);
  }

  @override
  void setParams(String params) {
    id = params;
  }
}

class SearchConversationUseCase extends UseCaseParams<dynamic, String> {
  final ChatRepository repository;
  late String keyword;

  SearchConversationUseCase({required this.repository});

  @override
  Future<void> exec() async {
    return repository.searchConversation(keyword);
  }

  @override
  void setParams(String params) {
    keyword = params;
  }
}

class SendMessageUseCase extends UseCaseParams<void, MessageInfo> {
  final ChatRepository repository;
  late MessageInfo messageInfo;

  SendMessageUseCase({required this.repository});

  @override
  Future<void> exec() async {
    return repository.sendMessage(messageInfo);
  }

  @override
  void setParams(MessageInfo params) {
    messageInfo = params;
  }
}

class FetchConversationUseCase
    extends UseCaseParams<List<ChatMessageEntity>, String> {
  final ChatRepository repository;
  late String conversationId;

  FetchConversationUseCase({required this.repository});

  @override
  Future<List<ChatMessageEntity>> exec() async {
    final result = await repository.fetchConversation(conversationId);
    return result.items.map((e) => e.toEntity()).toList();
  }

  @override
  void setParams(String params) {
    conversationId = params;
  }
}
