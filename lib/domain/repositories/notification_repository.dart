import 'package:glasses/data/models/notification_model.dart';

abstract class NotificationRepository {
  Future<NotificationsResponse> fetchNotification();
  Future<NotificationsResponse> fetchTechnicianNotification();
  Future<void> unReaderNotification(String id);
}