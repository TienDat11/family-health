part of 'notification_bloc.dart';

abstract class NotificationEvent extends BaseEvent {}

class InitialNotificationEvent extends NotificationEvent {}

class MarkAsReadNotificationEvent extends NotificationEvent {
  final String notificationId;
  MarkAsReadNotificationEvent(this.notificationId);
}

class MarkAllNotificationsReadEvent extends NotificationEvent {}

class RefreshNotificationEvent extends NotificationEvent {}

class LoadMoreNotificationEvent extends NotificationEvent {}
