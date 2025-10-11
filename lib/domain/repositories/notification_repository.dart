import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/data/requests/notification_list_request.dart';

abstract class NotificationRepository {
  Future<NotificationsResponse> fetchNotification(
      NotificationListRequest request);
  Future<NotificationsResponse> fetchTechnicianNotification(
      NotificationListRequest request);
  Future<void> unReaderNotification(String id);
  Future<void> markAllNotificationsRead();
}
