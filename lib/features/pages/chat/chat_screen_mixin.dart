import 'package:glasses/domain/entities/chat_list_item_entity.dart';

mixin ChatScreenMixin {
  void onSearch(String keyword);
  void onDelete(String id);
  void onItemClick(ChatListItemEntity chatListItemEntity);
}
