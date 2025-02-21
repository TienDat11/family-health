import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_swipe_action_cell/core/cell.dart';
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
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/headers/title_header.dart';
import 'package:glasses/features/widgets/textfields/ui_search_text_field.dart';

@RoutePage()
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen>
    with ChatScreenMixin, ConfirmDeleteConversationDialogDelegate {
  late ChatBloc _bloc;

  @override
  void initState() {
    _bloc = featureLocator.get<ChatBloc>();
    super.initState();
    _bloc.add(OnInitialize());
  }

  @override
  Widget build(BuildContext context) {
    return BaseView.bloc(
      bloc: _bloc,
      header: TitleHeader(title: context.chat),
      body: Column(
        children: [
          Container(
            color: UIColors.white,
            margin: EdgeInsets.symmetric(vertical: UISizes.width.w16),
            padding: EdgeInsets.all(UISizes.width.w16),
            child: UISearchTextField(onChanged: onSearch),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return BlocSelector<ChatBloc, ChatState, List<ChatListItemEntity>>(
      selector: (state) => state.chatList,
      builder: (context, chatList) {
        return ListView.separated(
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final entity = chatList.elementAt(index);
            return SwipeActionCell(
              backgroundColor: UIColors.white,
              key: ObjectKey(index),
              trailingActions: [
                SwipeAction(
                  widthSpace: UISizes.width.w56,
                  title: "Xoá",
                  style: TextStyle(
                    fontSize: UISizes.font.sp14,
                    color: UIColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  onTap: (CompletionHandler handler) async {
                    ConfirmDeleteConversationDialog(roomId: entity.id)
                      ..initialize(context: context)
                      ..delegate = this
                      ..show();
                  },
                  color: UIColors.red500,
                )
              ],
              child: ChatListItem(
                entity: entity,
                onTap: onItemClick,
              ),
            );
          },
          separatorBuilder: (_, __) {
            return _buildDivider(context);
          },
          itemCount: chatList.length,
        );
      },
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: UISizes.width.w16,
      ),
      height: 1,
      width: double.maxFinite,
      color: UIColors.packageDot,
    );
  }

  @override
  void onDelete(String id) {
    _bloc.add(OnDeleteRoom(roomId: id));
  }

  @override
  void onSearch(String keyword) {
    _bloc.add(OnSearch(keyword: keyword));
  }

  @override
  void onItemClick(ChatListItemEntity chatListItemEntity) {
    context.router.push(
      ConversationRoute(chatListItemEntity: chatListItemEntity),
    );
  }
}
