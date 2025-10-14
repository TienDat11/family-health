import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/techpages/notification/bloc/technician_notification_bloc.dart';
import '../notification_extensions.dart';
import 'package:glasses/features/techpages/notification/technician_notification_extensions.dart'
    as tech_ext;
import 'package:glasses/domain/enums/status_notification.dart';
import 'package:glasses/features/shared/ui_colors.dart';
import 'package:glasses/features/shared/ui_sizes.dart';
import 'package:glasses/features/shared/ui_svgs.dart';
import 'package:glasses/features/widgets/labels/ui_text.dart';
import 'package:intl/intl.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/features/feature_locator.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationModel notification;

  const NotificationItemWidget({
    super.key,
    required this.notification,
  });

  String _getIconForStatus(StatusNotification status) {
    switch (status) {
      case StatusNotification.Chat:
        return UISvgs.chatSvg;
      case StatusNotification.Order:
        return UISvgs.confirmOrderSvg;
      case StatusNotification.ConfirmOrder:
        return UISvgs.confirmOrderSvg;
      case StatusNotification.CancelOrder:
        return UISvgs.cancelSvg;
      case StatusNotification.Schedule:
        return UISvgs.scheduleSvg;
      case StatusNotification.Transaction:
        return UISvgs.approvalSvg;
      case StatusNotification.Approval:
        return UISvgs.approvalSvg;
      case StatusNotification.Complaint:
        return UISvgs.complaintSvg;
      case StatusNotification.BuyCombo:
        return UISvgs.confirmOrderSvg;
      case StatusNotification.Repair:
        return UISvgs.scheduleSvg; // chua co icon
      case StatusNotification.Rating:
        return UISvgs.scheduleSvg; // chua co icon
      case StatusNotification.NewSignUp:
      case StatusNotification.NewCtvKtv:
        return UISvgs.notificationSvg;
      case StatusNotification.LiveStream:
        return UISvgs.playSvg;
      case StatusNotification.LuckyNumber:
        return UISvgs.playSvg;
      case StatusNotification.Unknown:
      default:
        return UISvgs.notificationSvg;
    }
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays == 0) {
      return 'Hôm nay lúc ${DateFormat('HH:mm').format(dateTime)}';
    } else if (difference.inDays == 1) {
      return 'Hôm qua lúc ${DateFormat('HH:mm').format(dateTime)}';
    } else {
      return DateFormat('HH:mm, dd/MM/yyyy').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        if (notification.detail == null || notification.labels.isEmpty) return;

        final localStorage = featureLocator.get<StorageRepository>();
        final role = localStorage.getProfileRole();

        bool navigated = false;
        if (role == UserType.technician) {
          navigated = await notification.handleTechnicianNavigation(context);
        } else {
          navigated = await notification.handleNavigation(context);
        }

        if (navigated && !notification.isReaded) {
          if (role == UserType.technician) {
            context.read<TechnicianNotificationBloc>().add(
              MarkAsReadTechnicianNotificationEvent(notification.id),
            );
          } else {
            context.read<NotificationBloc>().add(
              MarkAsReadNotificationEvent(notification.id),
            );
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: notification.isReaded ? UIColors.white : UIColors.lightBlue50,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
                _getIconForStatus(notification.labels.first.status)),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: UIText(
                          title: notification.content,
                          titleColor: UIColors.primaryColor,
                          fontWeight: FontWeight.w700,
                          titleSize: UISizes.font.sp15,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!notification.isReaded)
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(left: 4),
                          decoration: BoxDecoration(
                            color: UIColors.primaryColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  UIText(
                    title: notification.description,
                    titleColor: UIColors.text,
                    fontWeight: FontWeight.w400,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  UIText(
                    title: _formatDateTime(notification.date),
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                    titleSize: UISizes.font.sp12,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
