import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/data/requests/notification_list_request.dart';
import 'package:glasses/domain/repositories/notification_repository.dart';

class FetchNotificationUsecases
    extends UseCaseParams<NotificationsResponse, NotificationListRequest> {
  final NotificationRepository repository;
  late NotificationListRequest _params;

  FetchNotificationUsecases({required this.repository});

  @override
  Future<NotificationsResponse> exec() async {
    return repository.fetchNotification(_params);
  }

  @override
  void setParams(NotificationListRequest params) {
    _params = params;
  }
}

class FetchTechnicianNotificationUsecases
    extends UseCaseParams<NotificationsResponse, NotificationListRequest> {
  final NotificationRepository repository;
  late NotificationListRequest _params;

  FetchTechnicianNotificationUsecases({required this.repository});

  @override
  Future<NotificationsResponse> exec() async {
    return repository.fetchTechnicianNotification(_params);
  }

  @override
  void setParams(NotificationListRequest params) {
    _params = params;
  }
}

class UnReadNotificationUseCase extends UseCaseParams<void, String> {
  final NotificationRepository repository;
  late String notificationId;

  UnReadNotificationUseCase({required this.repository});
  @override
  void setParams(String params) {
    notificationId = params;
  }

  @override
  Future<void> exec() async {
    await repository.unReaderNotification(notificationId);
  }
}

class MarkAllNotificationsReadUseCase extends UseCase<void> {
  final NotificationRepository repository;

  MarkAllNotificationsReadUseCase({required this.repository});

  @override
  Future<void> exec() async {
    await repository.markAllNotificationsRead();
  }
}
