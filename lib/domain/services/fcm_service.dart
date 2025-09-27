import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:glasses/shared/utils/log_utils.dart';

abstract class IFCMService {
  Future<void> initialize();
  Future<void> subscribeToTopic(String topic);
  Future<void> unsubscribeFromTopic(String topic);
}

abstract class ILocalNotificationService {
  Future<void> initialize();
  Future<void> showNotification(RemoteMessage message);
}

class LocalNotificationService implements ILocalNotificationService {
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin;

  LocalNotificationService({
    FlutterLocalNotificationsPlugin? localNotificationsPlugin,
  }) : _localNotificationsPlugin =
            localNotificationsPlugin ?? FlutterLocalNotificationsPlugin();

  @override
  Future<void> initialize() async {
    await _initializePlatformSettings();
    await _createNotificationChannel();
  }

  Future<void> _initializePlatformSettings() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _localNotificationsPlugin.initialize(settings);
  }

  Future<void> _createNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _localNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  @override
  Future<void> showNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null && android != null) {
      await _localNotificationsPlugin.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications.',
            importance: Importance.max,
            priority: Priority.high,
            icon: android.smallIcon,
          ),
          iOS: const DarwinNotificationDetails(),
        ),
      );
    }
  }
}

class FCMService implements IFCMService {
  final FirebaseMessaging _firebaseMessaging;
  final LocalNotificationService _localNotificationService;

  FCMService({
    FirebaseMessaging? firebaseMessaging,
    LocalNotificationService? localNotificationService,
  })  : _firebaseMessaging = firebaseMessaging ?? FirebaseMessaging.instance,
        _localNotificationService =
            localNotificationService ?? LocalNotificationService();

  @override
  Future<void> initialize() async {
    await _requestPermissions();
    await _localNotificationService.initialize();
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
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);
    await _handleInitialMessage();
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    LogUtils.i('Got a message whilst in the foreground!');
    LogUtils.i('Message data: ${message.data}');

    if (message.notification != null) {
      LogUtils.i(
          'Message also contained a notification: ${message.notification}');
      await _localNotificationService.showNotification(message);
    }
  }

  Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    LogUtils.i('Message opened app from background state!');
    LogUtils.i('Message data: ${message.data}');
  }

  Future<void> _handleInitialMessage() async {
    final initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      LogUtils.i('App opened from terminated state by notification!');
      LogUtils.i('Message data: ${initialMessage.data}');
    }
  }

  @override
  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
  }

  @override
  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  LogUtils.i('Handling a background message: ${message.messageId}');
}
