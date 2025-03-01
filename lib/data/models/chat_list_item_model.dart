import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/chat_user_model.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
part 'chat_list_item_model.freezed.dart';
part 'chat_list_item_model.g.dart';

@freezed
class ChatListItemModel with _$ChatListItemModel {
  const factory ChatListItemModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'users') required List<ChatUserModel> users,
    @JsonKey(name: 'status') required String status,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
  }) = _ChatListItemModel;

  factory ChatListItemModel.fromJson(Map<String, dynamic> json) =>
      _$ChatListItemModelFromJson(json);
}

extension ChatListItemModelMapper on ChatListItemModel {
  ChatListItemEntity toEntity() {
    return ChatListItemEntity(
      id: id,
      status: status,
      users: users.map((e) => e.toEntity()).toList(),
      updatedAt: updatedAt,
    );
  }
}
