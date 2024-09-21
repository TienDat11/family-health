import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:intl/intl.dart';

class ChatListItem extends StatefulWidget {
  final ChatListItemEntity chatListItemEntity;
  final Function(String id) onDeleted;
  final Function(ChatListItemEntity chatListItemEntity) onTap;
  const ChatListItem({
    super.key,
    required this.chatListItemEntity,
    required this.onDeleted,
    required this.onTap,
  });

  @override
  State<ChatListItem> createState() => _ChatListItemState();
}

class _ChatListItemState extends State<ChatListItem> {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: UIColors.white,
      child: InkWell(
        onTap: () => widget.onTap(widget.chatListItemEntity),
        child: Dismissible(
          key: ValueKey<String>(widget.chatListItemEntity.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => widget.onDeleted(widget.chatListItemEntity.id),
          confirmDismiss: (direction) async {
            final confirmDialog = ConfirmDeleteConversationDialog()
              ..initialize(context: context);
            return (await confirmDialog.show()) as bool?;
          },
          background: Container(
            padding: EdgeInsets.only(right: UISizes.width.w27),
            alignment: Alignment.centerRight,
            color: UIColors.red600,
            child: UIText(
              title: context.delete,
              fontWeight: FontWeight.w600,
              titleColor: UIColors.white,
            ),
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              vertical: UISizes.width.w13,
              horizontal: UISizes.width.w16,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildAvatar(),
                SizedBox(width: UISizes.width.w12),
                _buildChatInfo(context),
                if (!widget.chatListItemEntity.isRead) _buildActiveIcon(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        CircleAvatar(
          radius: UISizes.width.w24,
          backgroundColor: UIColors.white,
          backgroundImage: NetworkImage(
            widget.chatListItemEntity.profileImageUrl,
          ),
        ),
        if (widget.chatListItemEntity.isOnline)
          CircleAvatar(
            radius: UISizes.width.w6,
            backgroundColor: UIColors.white,
            child: CircleAvatar(
              radius: UISizes.width.w4,
              backgroundColor: UIColors.green400,
            ),
          )
      ],
    );
  }

  Widget _buildChatInfo(BuildContext context) {
    return Flexible(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIText(
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            title: widget.chatListItemEntity.senderName,
            fontWeight: FontWeight.w600,
            titleSize: UISizes.font.sp16,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: UIText(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  titleColor: UIColors.title,
                  title: widget.chatListItemEntity.message,
                  fontWeight: FontWeight.w600,
                  titleSize: UISizes.font.sp14,
                ),
              ),
              SizedBox(width: UISizes.width.w2),
              UIText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                title: formatDateTime(context, widget.chatListItemEntity.time),
                titleColor: UIColors.hint,
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.italic,
                titleSize: UISizes.font.sp14,
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildActiveIcon() {
    return Padding(
      padding: EdgeInsets.only(left: UISizes.width.w8),
      child: CircleAvatar(
        radius: UISizes.width.w4,
        backgroundColor: UIColors.lightBlue500,
      ),
    );
  }

  String formatDateTime(BuildContext context, DateTime dateTime) {
    final date = dateTime.toLocal();
    DateTime now = DateTime.now();
    // Get the current locale of the app
    Locale locale = Localizations.localeOf(context);
    final languageCode = locale.toString();
    var timeFormat = DateFormat.jm(languageCode == "vi" ? "en" : languageCode);
    var weekDayFormat = DateFormat.EEEE(languageCode);
    var dateMonthFormat = DateFormat.MMMd(languageCode);

    // If the date is today
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return timeFormat.format(date);
    }

    // If the date is within the current week
    DateTime startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    DateTime endOfWeek = now.add(Duration(days: 7 - now.weekday));

    if (date.isAfter(startOfWeek) && date.isBefore(endOfWeek)) {
      return weekDayFormat.format(date);
    }

    // If the date is outside the current week (show day and month)
    return dateMonthFormat.format(date);
  }
}
