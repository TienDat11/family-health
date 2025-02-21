import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/domain/entities/chat_list_item_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';

class ConversationHeader extends StatelessWidget {
  final ChatListItemEntity chatListItemEntity;
  const ConversationHeader({super.key, required this.chatListItemEntity});

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.only(top: statusBarHeight),
      height: kToolbarHeight + statusBarHeight,
      decoration: BoxDecoration(
        color: UIColors.white,
        boxShadow: [
          BoxShadow(
            color: UIColors.black.withOpacity(0.04),
            spreadRadius: 0,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: UISizes.width.w4),
          IconButton(
            onPressed: () => context.router.maybePop(),
            icon: SvgPicture.asset(
              UISvgs.arrowLeftSvg,
              colorFilter: ColorFilter.mode(UIColors.text, BlendMode.srcIn),
              width: UISizes.width.w24,
            ),
          ),
          SizedBox(width: UISizes.width.w4),
          // CircleAvatar(
          //   radius: UISizes.width.w20,
          //   backgroundColor: UIColors.white,
          //   backgroundImage: NetworkImage(
          //     chatListItemEntity.profileImageUrl,
          //   ),
          // ),
          SizedBox(width: UISizes.width.w8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // UIText(
                //   title: chatListItemEntity.senderName,
                //   titleSize: UISizes.font.sp16,
                //   fontWeight: FontWeight.w600,
                //   maxLines: 1,
                //   overflow: TextOverflow.ellipsis,
                // ),
                // if (chatListItemEntity.isOnline)
                //   Row(
                //     children: [
                //       CircleAvatar(
                //         radius: UISizes.width.w5,
                //         backgroundColor: UIColors.green400,
                //       ),
                //       SizedBox(width: UISizes.width.w4),
                //       UIText(title: context.active)
                //     ],
                //   )
              ],
            ),
          ),
          SizedBox(width: UISizes.width.w16),
        ],
      ),
    );
  }
}
