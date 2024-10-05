import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
part 'chat_list_item_model.freezed.dart';
part 'chat_list_item_model.g.dart';

@freezed
class ChatListItemModel with _$ChatListItemModel {
  const factory ChatListItemModel({
    required String id,
    @JsonKey(name: 'sender_name') required String senderName,
    required String message,
    required DateTime time,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'is_online') required bool isOnline,
    @JsonKey(name: 'profile_image_url') required String profileImageUrl,
  }) = _ChatListItemModel;

  factory ChatListItemModel.fromJson(Map<String, dynamic> json) =>
      _$ChatListItemModelFromJson(json);
}

extension ChatListItemModelMapper on ChatListItemModel {
  ChatListItemEntity toEntity() {
    return ChatListItemEntity(
      id: id,
      senderName: senderName,
      message: message,
      time: time,
      profileImageUrl: profileImageUrl,
      isOnline: isOnline,
      isRead: isRead,
    );
  }
}
