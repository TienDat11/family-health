part of 'technician_notification_bloc.dart';

abstract class TechnicianNotificationEvent extends BaseEvent {}

class InitialTechnicianNotificationEvent extends TechnicianNotificationEvent {}

class RefreshTechnicianNotificationEvent extends TechnicianNotificationEvent {}

class LoadMoreTechnicianNotificationEvent extends TechnicianNotificationEvent {}

class MarkAllTechnicianNotificationsReadEvent extends TechnicianNotificationEvent {}

class MarkAsReadTechnicianNotificationEvent extends TechnicianNotificationEvent {
  final String notificationId;
  MarkAsReadTechnicianNotificationEvent(this.notificationId);
}

class MarkAsReadTechnicianByContextEvent extends TechnicianNotificationEvent {
  final String? orderId;
  final String? techOrderId;
  final String? type;
  MarkAsReadTechnicianByContextEvent({this.orderId, this.techOrderId, this.type});
}
