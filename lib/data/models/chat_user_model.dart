import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';

part 'chat_user_model.freezed.dart';
part 'chat_user_model.g.dart';

@freezed
class ChatUserModel with _$ChatUserModel {
  const factory ChatUserModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'fullName') required String fullName,
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'avatar') required String? avatar,
  }) = _ChatUserModel;

  factory ChatUserModel.fromJson(Map<String, dynamic> json) =>
      _$ChatUserModelFromJson(json);
}

extension ChatUserModelMapper on ChatUserModel {
  ChatUserEntity toEntity() {
    return ChatUserEntity(
      id: id,
      fullName: fullName,
      username: username,
      avatar: avatar,
    );
  }
}
