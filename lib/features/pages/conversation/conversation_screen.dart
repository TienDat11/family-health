import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/domain/entities/chat_message_entity.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/conversation/bloc/conversation_bloc.dart';
import 'package:glasses/features/pages/conversation/conversation_screen_mixin.dart';
import 'package:glasses/features/pages/conversation/widgets/chat_message_widget.dart';
import 'package:glasses/features/pages/conversation/widgets/conversation_header.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/common/base_view.dart';
import 'package:glasses/features/widgets/textfields/textfields.dart';

@RoutePage()
class ConversationScreen extends StatefulWidget {
  final ChatListItemEntity chatListItemEntity;
  const ConversationScreen({super.key, required this.chatListItemEntity});

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen>
    with ConversationScreenMixin {
  late final _textController = TextEditingController();
  late final _bloc = featureLocator.get<ConversationBloc>();

  @override
  void initState() {
    _bloc.add(Initialize(conversationId: widget.chatListItemEntity.id));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BaseView(
        safeArea: true,
        header:
            ConversationHeader(chatListItemEntity: widget.chatListItemEntity),
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        Expanded(
            child: BlocSelector<ConversationBloc, ConversationState,
                List<ChatMessageEntity>>(
          selector: (state) => state.messages,
          builder: (context, messages) {
            return ListView.builder(
              reverse: true,
              itemCount: messages.length,
              padding: EdgeInsets.all(UISizes.width.w16),
              itemBuilder: (context, index) {
                return ChatMessageWidget(
                  message: messages[index],
                  prevMessage:
                      index == messages.length - 1 ? null : messages[index + 1],
                  nextMessage: index == 0 ? null : messages[index - 1],
                );
              },
            );
          },
        )),
        _buildSendMessageForm()
      ],
    );
  }

  Widget _buildSendMessageForm() {
    return Container(
      padding: EdgeInsets.only(
        top: UISizes.width.w16,
        left: UISizes.width.w16,
        right: UISizes.width.w16,
        bottom: UISizes.width.w8,
      ),
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: Row(
        children: [
          Expanded(child: UIChatTextField(controller: _textController)),
          SizedBox(width: UISizes.width.w12),
          InkWell(
            onTap: () => onSendMessagePressed(),
            child: SvgPicture.asset(UISvgs.sendSvg),
          )
        ],
      ),
    );
  }

  @override
  void onSendMessagePressed() {
    final message = _textController.text.trim();
    _textController.clear();
    _bloc.add(SendMessage(
      senderId: widget.chatListItemEntity.id,
      conversationId: widget.chatListItemEntity.id,
      message: message,
    ));
  }
}
