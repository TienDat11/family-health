import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/techpages/notification/bloc/technician_notification_bloc.dart';

abstract class INotificationNavigationService {
  void navigateToNotificationScreen(UserType userType);
}

class NotificationService implements INotificationNavigationService {
  final FirebaseMessaging _firebaseMessaging;
  final StorageRepository _storageRepository;
  final NotificationBloc _notificationBloc;
  final TechnicianNotificationBloc _technicianNotificationBloc;
  
  static Function(String route)? _navigationCallback;

  NotificationService({
    FirebaseMessaging? firebaseMessaging,
    StorageRepository? storageRepository,
    NotificationBloc? notificationBloc,
    TechnicianNotificationBloc? technicianNotificationBloc,
  }) : 
    _firebaseMessaging = firebaseMessaging ?? FirebaseMessaging.instance,
    _storageRepository = storageRepository ?? featureLocator<StorageRepository>(),
    _notificationBloc = notificationBloc ?? featureLocator<NotificationBloc>(),
    _technicianNotificationBloc = technicianNotificationBloc ?? featureLocator<TechnicianNotificationBloc>();

  static void setNavigationCallback(Function(String route) callback) {
    _navigationCallback = callback;
  }

  Future<void> initialize() async {
    await _requestPermissions();
    await _setupMessageHandlers();
  }

  Future<void> _requestPermissions() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    try {
      final userType = _storageRepository.getProfileRole();
      _refreshNotificationData(userType);
    } catch (e) {
      debugPrint('Error handling foreground message: $e');
    }
  }

  Future<void> _handleNotificationClick(RemoteMessage message) async {
    try {
      final userType = _storageRepository.getProfileRole();
      _refreshNotificationData(userType);
      navigateToNotificationScreen(userType);
    } catch (e) {
      debugPrint('Error handling notification click: $e');
    }
  }

  void _refreshNotificationData(UserType userType) {
    if (userType == UserType.technician) {
      _technicianNotificationBloc.add(InitialTechnicianNotificationEvent());
    } else {
      _notificationBloc.add(InitialNotificationEvent());
    }
  }

  @override
  void navigateToNotificationScreen(UserType userType) {
    final route = userType == UserType.technician 
        ? '/technician-notification' 
        : '/notification';
    _navigationCallback?.call(route);
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    final storageRepository = featureLocator<StorageRepository>();
    final userType = storageRepository.getProfileRole();
    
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
