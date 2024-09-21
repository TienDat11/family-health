import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/chat_message_entity.dart' as entity;

part 'chat_message_model.freezed.dart';
part 'chat_message_model.g.dart';

enum MessageType { text, image }

@freezed
class ChatMessageModel with _$ChatMessageModel {
  const factory ChatMessageModel({
    required String id,
    required String senderName,
    required String message,
    @JsonKey(name: 'message_type') required MessageType messageType,
    required DateTime time,
    @JsonKey(name: 'is_read') required bool isRead,
    @JsonKey(name: 'is_online') required bool isOnline,
    @JsonKey(name: 'profile_image_url') required String profileImageUrl,
    @JsonKey(name: 'image_urls') List<String>? imageUrls,
  }) = _ChatMessageModel;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageModelFromJson(json);
}

extension ChatMessageModelMapper on ChatMessageModel {
  entity.ChatMessageEntity toEntity() {
    return entity.ChatMessageEntity(
      id: id,
      senderName: senderName,
      message: message,
      messageType: entity.MessageType.values.byName(messageType.name),
      time: time,
      isRead: isRead,
      isOnline: isOnline,
      profileImageUrl: profileImageUrl,
    );
  }
}
