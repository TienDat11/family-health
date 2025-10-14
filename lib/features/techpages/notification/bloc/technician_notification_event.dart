part of 'technician_notification_bloc.dart';

abstract class TechnicianNotificationEvent extends BaseEvent {}

class InitialTechnicianNotificationEvent extends TechnicianNotificationEvent {}

class RefreshTechnicianNotificationEvent extends TechnicianNotificationEvent {}

class LoadMoreTechnicianNotificationEvent
    extends TechnicianNotificationEvent {}

class MarkAllTechnicianNotificationsReadEvent
    extends TechnicianNotificationEvent {}

class MarkAsReadTechnicianNotificationEvent
    extends TechnicianNotificationEvent {
  final String notificationId;
  MarkAsReadTechnicianNotificationEvent(this.notificationId);
}
