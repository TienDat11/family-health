import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/data/requests/notification_list_request.dart';
import 'package:glasses/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl extends NotificationRepository {
  final ApiClient client;
  NotificationRepositoryImpl({required this.client});

  @override
  Future<NotificationsResponse> fetchNotification(
    NotificationListRequest request,
  ) async {
    final response = await client.get(
      ApiEndpoints.notificationUser,
      queryParameters: request.toQueryParameters(),
    );
    return NotificationsResponse.fromJson(response.data);
  }

  @override
  Future<NotificationsResponse> fetchTechnicianNotification(
    NotificationListRequest request,
  ) async {
    final queryParameters = request.toQueryParameters()
      ..['role'] = 'technician';
    final response = await client.get(
      ApiEndpoints.notificationUser,
      queryParameters: queryParameters,
    );
    return NotificationsResponse.fromJson(response.data);
  }

  @override
  Future<void> unReaderNotification(String id) async {
    await client.patch("${ApiEndpoints.notification}/$id");
  }

  @override
  Future<void> markAllNotificationsRead() async {
    await client.patch(ApiEndpoints.notificationsReadAll);
  }
}
