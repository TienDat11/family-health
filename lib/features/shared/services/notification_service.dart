import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/techpages/notification/bloc/technician_notification_bloc.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final StorageRepository _storage = featureLocator<StorageRepository>();
  final NotificationBloc _notificationBloc = featureLocator<NotificationBloc>();
  final TechnicianNotificationBloc _technicianNotificationBloc =
      featureLocator<TechnicianNotificationBloc>();

  Future<void> initialize() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    try {
      final userType = _storage.getProfileRole();

      if (userType == UserType.technician) {
        _technicianNotificationBloc.add(InitialTechnicianNotificationEvent());
      } else {
        _notificationBloc.add(InitialNotificationEvent());
      }
    } catch (e) {
      debugPrint('Error handling foreground message: $e');
    }
  }

  Future<void> _handleNotificationClick(RemoteMessage message) async {
    try {
      final userType = _storage.getProfileRole();

      if (userType == UserType.technician) {
        _technicianNotificationBloc.add(InitialTechnicianNotificationEvent());
      } else {
        _notificationBloc.add(InitialNotificationEvent());
      }
    } catch (e) {
      debugPrint('Error handling notification click: $e');
    }
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    final storage = featureLocator<StorageRepository>();
    final userType = storage.getProfileRole();

    if (userType == UserType.technician) {
      featureLocator<TechnicianNotificationBloc>()
          .add(InitialTechnicianNotificationEvent());
    } else {
      featureLocator<NotificationBloc>().add(InitialNotificationEvent());
    }
  } catch (e) {
    debugPrint('Error handling background message: $e');
  }
}
