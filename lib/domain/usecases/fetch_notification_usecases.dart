import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/repositories/notification_repository.dart';

class FetchNotificationUsecases extends UseCase<NotificationsResponse> {
  final NotificationRepository repository;

  FetchNotificationUsecases({required this.repository});

  @override
  Future<NotificationsResponse> exec() async {
    return await repository.fetchNotification();
  }
}

class FetchTechnicianNotificationUsecases
    extends UseCase<NotificationsResponse> {
  final NotificationRepository repository;

  FetchTechnicianNotificationUsecases({required this.repository});

  @override
  Future<NotificationsResponse> exec() async {
    return await repository.fetchTechnicianNotification();
  }
}
