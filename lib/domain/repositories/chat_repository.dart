import 'package:glasses/data/models/chat_list_item_model.dart';
import 'package:glasses/data/models/chat_message_model.dart';
import 'package:glasses/data/requests/message_info.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ChatRepository {
  Future<ApiListResponse<ChatListItemModel>> fetchChatList();
  Future<ApiListResponse<ChatMessageModel>> fetchConversation(
    String conversationId,
  );
  Future<void> deleteConversation(String id);
  Future<dynamic> searchConversation(String id);
  Future<void> sendMessage(MessageInfo messageInfo);
}
