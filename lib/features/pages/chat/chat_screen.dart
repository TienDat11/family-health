import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/chat/bloc/chat_bloc.dart';
import 'package:glasses/features/pages/chat/chat_screen_mixin.dart';
import 'package:glasses/features/pages/chat/widgets/chat_list_item.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/app_bar/common_app_bar.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/textfields/ui_search_text_field.dart';

@RoutePage()
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with ChatScreenMixin {
  late final _bloc = featureLocator.get<ChatBloc>();

  @override
  void initState() {
    _bloc.add(OnInitialize());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BaseView(
        appBar: CommonAppBar(title: context.transactionHistory),
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return BlocSelector<ChatBloc, ChatState, List<ChatListItemEntity>>(
      selector: (state) => state.chatList,
      builder: (context, chatList) {
        return ListView.builder(
          itemBuilder: (context, index) {
            if (index == 0) {
              return Container(
                color: UIColors.white,
                margin: EdgeInsets.symmetric(vertical: UISizes.width.w16),
                padding: EdgeInsets.all(UISizes.width.w16),
                child: UISearchTextField(onChanged: onSearch),
              );
            }
            final chatListItemEntity = chatList[index - 1];
            return ChatListItem(
              chatListItemEntity: chatListItemEntity,
              onDeleted: (id) => deleteConversation(id),
              onTap: tapChatListItem,
            );
          },
          itemCount: chatList.length + 1,
        );
      },
    );
  }

  @override
  void deleteConversation(String id) {
    _bloc.add(OnDeleteConversation(conversationId: id));
  }

  @override
  void onSearch(String keyword) {
    _bloc.add(OnSearch(keyword: keyword));
  }

  @override
  void tapChatListItem(ChatListItemEntity chatListItemEntity) {
    context.router.push(
      ConversationRoute(chatListItemEntity: chatListItemEntity),
    );
  }
}
