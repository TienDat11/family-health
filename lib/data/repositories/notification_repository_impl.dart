import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl extends NotificationRepository {
  final ApiClient client;
  NotificationRepositoryImpl({required this.client});

  @override
  Future<NotificationsResponse> fetchNotification() async {
    Response response = await client.get(ApiEndpoints.notificationUser);
    NotificationsResponse data = NotificationsResponse.fromJson(response.data);
    return data;
  }

  @override
  Future<NotificationsResponse> fetchTechnicianNotification() async {
    Response response =
        await client.get("${ApiEndpoints.notificationUser}/?role=technician");
    NotificationsResponse data = NotificationsResponse.fromJson(response.data);
    return data;
  }

  @override
  Future<void> unReaderNotification(String id) async {
    await client.patch("${ApiEndpoints.notification}/$id");
  }
}
