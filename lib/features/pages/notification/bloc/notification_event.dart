part of 'notification_bloc.dart';

abstract class NotificationEvent extends BaseEvent {}

class InitialNotificationEvent extends NotificationEvent {}

class MarkAsReadNotificationEvent extends NotificationEvent {
  final String notificationId;
  MarkAsReadNotificationEvent(this.notificationId);
}
