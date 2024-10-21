import 'package:flutter/material.dart';
import 'package:glasses/domain/entities/chat_message_entity.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_strings.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:intl/intl.dart';

enum MessagePosition {
  topLeft,
  centerLeft,
  bottomLeft,
  left,
  topRight,
  centerRight,
  bottomRight,
  right,
}

class ChatMessageWidget extends StatefulWidget {
  final ChatMessageEntity message;
  final ChatMessageEntity? prevMessage;
  final ChatMessageEntity? nextMessage;

  const ChatMessageWidget({
    super.key,
    required this.prevMessage,
    required this.message,
    required this.nextMessage,
  });

  @override
  State<ChatMessageWidget> createState() => _ChatMessageWidgetState();
}

class _ChatMessageWidgetState extends State<ChatMessageWidget> {
  @override
  Widget build(BuildContext context) {
    final messagePosition = getMessagePosition();
    if (messagePosition == MessagePosition.left ||
        messagePosition == MessagePosition.topLeft ||
        messagePosition == MessagePosition.centerLeft ||
        messagePosition == MessagePosition.bottomLeft) {
      return _buildLeftMessage(
        message: widget.message,
        position: messagePosition,
      );
    }
    return _buildRightMessage(
      message: widget.message,
      position: messagePosition,
    );
  }

  Widget _buildLeftMessage({
    required ChatMessageEntity message,
    required MessagePosition position,
  }) {
    final double topLeftRadius = position == MessagePosition.left
        ? 0
        : position == MessagePosition.topLeft
            ? UISizes.width.w24
            : position == MessagePosition.bottomLeft
                ? 0
                : UISizes.width.w8;
    final double bottomLeftRadius = position == MessagePosition.left
        ? UISizes.width.w24
        : position == MessagePosition.topLeft
            ? 0
            : position == MessagePosition.bottomLeft
                ? UISizes.width.w24
                : 8;
    double topRightRadius = UISizes.width.w24;
    double bottomRightRadius = UISizes.width.w24;
    return Padding(
      padding: EdgeInsets.only(
        top: !(isMessageSendByMe(widget.prevMessage) ?? true)
            ? UISizes.width.w4
            : UISizes.width.w12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!getTimeLabel().isNullOrEmpty)
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(bottom: UISizes.width.w8),
                child: UIText(
                  title: getTimeLabel(),
                  titleColor: UIColors.gray800,
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: UISizes.width.w16,
                backgroundImage: NetworkImage(message.profileImageUrl),
              ),
              SizedBox(width: UISizes.width.w8),
              Flexible(
                child: Container(
                  decoration: BoxDecoration(
                    color: UIColors.enableBorder,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(topLeftRadius),
                      topRight: Radius.circular(topRightRadius),
                      bottomLeft: Radius.circular(bottomLeftRadius),
                      bottomRight: Radius.circular(bottomRightRadius),
                    ),
                  ),
                  padding: EdgeInsets.all(UISizes.width.w12),
                  child: UIText(title: message.message),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRightMessage({
    required ChatMessageEntity message,
    required MessagePosition position,
  }) {
    final double topRightRadius = position == MessagePosition.right
        ? UISizes.width.w24
        : position == MessagePosition.topRight
            ? UISizes.width.w24
            : position == MessagePosition.bottomRight
                ? 0
                : UISizes.width.w8;
    final double bottomRightRadius = position == MessagePosition.right
        ? 0
        : position == MessagePosition.topRight
            ? 0
            : position == MessagePosition.bottomRight
                ? UISizes.width.w24
                : UISizes.width.w8;
    final double topLeftRadius = UISizes.width.w24;
    final double bottomLeftRadius = UISizes.width.w24;
    return Padding(
      padding: EdgeInsets.only(
        top: (isMessageSendByMe(widget.prevMessage) ?? true)
            ? UISizes.width.w4
            : UISizes.width.w12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!getTimeLabel().isNullOrEmpty)
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: EdgeInsets.only(bottom: UISizes.width.w8),
                child: UIText(
                  title: getTimeLabel(),
                  titleColor: UIColors.gray800,
                  titleSize: UISizes.font.sp12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  UIColors.splashGradientTop,
                  UIColors.splashGradientBottom,
                ],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(topLeftRadius),
                topRight: Radius.circular(topRightRadius),
                bottomLeft: Radius.circular(bottomLeftRadius),
                bottomRight: Radius.circular(bottomRightRadius),
              ),
            ),
            padding: EdgeInsets.all(UISizes.width.w12),
            child: UIText(title: message.message, titleColor: UIColors.white),
          ),
          if (widget.nextMessage == null)
            UIText(
              title: widget.message.isRead
                  ? context.viewed
                  : timeAgo(widget.message.time),
              titleColor: UIColors.gray500,
              titleSize: UISizes.font.sp12,
              fontWeight: FontWeight.w500,
            )
        ],
      ),
    );
  }

  bool? isMessageSendByMe(ChatMessageEntity? message) {
    if (message == null) return null;
    return message.senderName == 'Me';
  }

  MessagePosition getMessagePosition() {
    final isMessageSentByMe = isMessageSendByMe(widget.message) ?? true;
    final isPrevMessageSentByMe = isMessageSendByMe(widget.prevMessage);
    final isNextMessageSentByMe = isMessageSendByMe(widget.nextMessage);
    if (isPrevMessageSentByMe == null && isNextMessageSentByMe == null) {
      if (isMessageSentByMe) {
        return MessagePosition.right;
      } else {
        return MessagePosition.left;
      }
    }
    if (isPrevMessageSentByMe == null || isNextMessageSentByMe == null) {
      if (isPrevMessageSentByMe == null) {
        if (isMessageSentByMe) {
          if (isNextMessageSentByMe!) {
            return MessagePosition.topRight;
          } else {
            return MessagePosition.right;
          }
        } else {
          if (!isNextMessageSentByMe!) {
            return MessagePosition.topLeft;
          } else {
            return MessagePosition.left;
          }
        }
      }
      if (isNextMessageSentByMe == null) {
        if (isMessageSentByMe) {
          if (isPrevMessageSentByMe) {
            return MessagePosition.bottomRight;
          } else {
            return MessagePosition.right;
          }
        } else {
          if (!isPrevMessageSentByMe) {
            return MessagePosition.bottomLeft;
          } else {
            return MessagePosition.left;
          }
        }
      }
    }

    if (isMessageSentByMe) {
      if (isPrevMessageSentByMe) {
        if (isNextMessageSentByMe) {
          return MessagePosition.centerRight;
        } else {
          return MessagePosition.bottomRight;
        }
      } else {
        if (isNextMessageSentByMe) {
          return MessagePosition.topRight;
        } else {
          return MessagePosition.right;
        }
      }
    } else {
      if (!isPrevMessageSentByMe) {
        if (!isNextMessageSentByMe) {
          return MessagePosition.centerLeft;
        } else {
          return MessagePosition.bottomLeft;
        }
      } else {
        if (!isNextMessageSentByMe) {
          return MessagePosition.topLeft;
        } else {
          return MessagePosition.left;
        }
      }
    }
  }

  String getTimeLabel() {
    if (widget.prevMessage == null) {
      return formatDateTime(widget.message.time);
    }
    if (isMessageSendByMe(widget.message) ?? true) {
      final differenceTime =
          widget.message.time.difference(widget.prevMessage!.time).abs();
      if (!isMessageSendByMe(widget.prevMessage)! &&
          (differenceTime.inMinutes >= 30)) {
        return formatDateTime(widget.message.time);
      }
    } else {
      final differenceTime =
          widget.message.time.difference(widget.prevMessage!.time).abs();
      if (isMessageSendByMe(widget.prevMessage)! &&
          (differenceTime.inMinutes >= 30)) {
        return formatDateTime(widget.message.time);
      }
    }
    return '';
  }

  String formatDateTime(DateTime date) {
    final dateTime = date.toLocal();
    DateTime now = DateTime.now();
    Locale locale = Localizations.localeOf(context);
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    final isSameWeek = dateTime.isAfter(startOfWeek) &&
        dateTime.isBefore(endOfWeek.add(const Duration(days: 1)));
    final isSameDay = now.day == dateTime.day &&
        now.month == dateTime.month &&
        now.year == dateTime.year;
    if (isSameDay) {
      return DateFormat('h:mm a', locale.languageCode).format(dateTime);
    } else if (isSameWeek) {
      return DateFormat('EEEE h:mm a', locale.languageCode).format(dateTime);
    } else {
      return DateFormat('dd/MM/yyyy', locale.languageCode).format(dateTime);
    }
  }

  String timeAgo(DateTime dateTime) {
    final Duration diff = DateTime.now().difference(dateTime.toLocal()).abs();
    if (diff.inDays > 0) {
      return context.sentDate(DateFormat('dd/MM/yyyy').format(dateTime));
    } else if (diff.inHours > 0) {
      return context.sentHoursAgo(diff.inHours.toString());
    } else if (diff.inMinutes > 0) {
      return context.sentMinutesAgo(diff.inMinutes.toString());
    } else {
      return context.sent;
    }
  }
}
