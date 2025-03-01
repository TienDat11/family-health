import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/pages/chat/widgets/chat_user_avatar.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:intl/intl.dart';

class ChatListItem extends StatefulWidget {
  final ChatListItemEntity entity;
  final Function(ChatListItemEntity chatListItemEntity) onTap;
  const ChatListItem({
    super.key,
    required this.entity,
    required this.onTap,
  });

  @override
  State<ChatListItem> createState() => _ChatListItemState();
}

class _ChatListItemState extends State<ChatListItem> {
  late String? profileId;
  late StorageRepository storage;
  @override
  void initState() {
    storage = featureLocator.get();
    profileId = storage.getProfileId();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ChatUserEntity? receiver;
    int idx = widget.entity.users.indexWhere((e) {
      return e.id != profileId;
    });
    if (idx != -1) {
      receiver = widget.entity.users.elementAt(idx);
    }
    return Container(
      color: UIColors.white,
      padding: EdgeInsets.symmetric(
        vertical: UISizes.height.h12,
        horizontal: UISizes.width.w16,
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                _buildAvatar(receiver: receiver),
                SizedBox(width: UISizes.width.w12),
                Expanded(child: _buildChatInfo(context, receiver: receiver)),
                SizedBox(width: UISizes.width.w12),
              ],
            ),
          ),
          Visibility(
            visible: false,
            child: _buildActiveIcon(),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar({ChatUserEntity? receiver}) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        ChatUserAvatar(
          avatarUrl: receiver?.avatar,
          fullName: receiver?.fullName ?? "A",
        ),
        // Visibility(
        //   visible: widget.chatListItemEntity.isOnline,
        //   child: CircleAvatar(
        //     radius: UISizes.width.w6,
        //     backgroundColor: UIColors.white,
        //     child: CircleAvatar(
        //       radius: UISizes.width.w4,
        //       backgroundColor: UIColors.green400,
        //     ),
        //   ),
        // )
      ],
    );
  }

  Widget _buildChatInfo(BuildContext context, {ChatUserEntity? receiver}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UIText(
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          title: receiver?.fullName ?? Constants.kEmpty,
          fontWeight: FontWeight.w600,
          titleSize: UISizes.font.sp16,
        ),
        SizedBox(height: UISizes.height.h4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Flexible(
            //   child: UIText(
            //     maxLines: 1,
            //     overflow: TextOverflow.ellipsis,
            //     titleColor: UIColors.title,
            //     title: widget.chatListItemEntity.message,
            //     fontWeight: widget.chatListItemEntity.isRead
            //         ? FontWeight.w400
            //         : FontWeight.w600,
            //     titleSize: UISizes.font.sp14,
            //   ),
            // ),
            SizedBox(width: UISizes.width.w2),
            UIText(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              title: formatDateTime(context, widget.entity.updatedAt),
              titleColor: UIColors.hint,
              fontWeight: FontWeight.w400,
              fontStyle: FontStyle.italic,
              titleSize: UISizes.font.sp14,
            ),
          ],
        )
      ],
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
