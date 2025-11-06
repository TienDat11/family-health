import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/techpages/notification/bloc/technician_notification_bloc.dart';
import 'package:glasses/setup_locator.dart';
import 'package:firebase_core/firebase_core.dart';

abstract class IUnifiedNotificationService {
  Future<void> initialize();
  Future<void> subscribeToTopic(String t);
  Future<void> unsubscribeFromTopic(String t);
  void navigateToNotificationScreen(UserType userType);
}

String? _clean(dynamic v) {
  if (v == null) return null;
  final s = v.toString().trim();
  if (s.isEmpty) return null;
  final unq = (s.length >= 2 &&
          ((s.startsWith('"') && s.endsWith('"')) ||
              (s.startsWith("'") && s.endsWith("'"))))
      ? s.substring(1, s.length - 1).trim()
      : s;
  final low = unq.toLowerCase();
  if (low.isEmpty || low == 'null' || low == '""' || low == "''") return null;
  return unq;
}

Map<String, dynamic>? _decodePossiblyEscapedJson(dynamic raw) {
  if (raw == null) return null;
  if (raw is Map<String, dynamic>) return raw;
  if (raw is! String) return null;
  dynamic cur = raw.trim();
  for (var i = 0; i < 2; i++) {
    try {
      final d = jsonDecode(cur);
      if (d is Map<String, dynamic>) return d;
      if (d is String) {
        cur = d;
        continue;
      }
      break;
    } catch (_) {
      break;
    }
  }
  return null;
}

String? _pickFirst(Map<String, dynamic> m, List<String> keys) {
  for (final k in keys) {
    final v = m[k] ?? m[k.toLowerCase()];
    final s = _clean(v);
    if (s != null) return s;
  }
  return null;
}

Map<String, dynamic> _mergeShallow(List<Map<String, dynamic>?> parts) {
  final out = <String, dynamic>{};
  for (final p in parts) {
    if (p == null) continue;
    for (final e in p.entries) {
      final val = _clean(e.value) ?? e.value;
      if (val != null) out[e.key] = val;
    }
  }
  return out;
}

class _FcmPayload {
  final String? type;
  final String? route;
  final String? orderId;
  final String? techOrderId;
  final String? notificationId;
  final String? transactionId;
  final String? complaintId;
  final Map<String, dynamic> raw;
  _FcmPayload({
    this.type,
    this.route,
    this.orderId,
    this.techOrderId,
    this.notificationId,
    this.transactionId,
    this.complaintId,
    required this.raw,
  });
  bool get hasNotificationId => _clean(notificationId) != null;
}

class UnifiedNotificationService implements IUnifiedNotificationService {
  final FirebaseMessaging _firebaseMessaging;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin;
  final StorageRepository _storageRepository;
  final NotificationBloc _notificationBloc;
  final TechnicianNotificationBloc _technicianNotificationBloc;

  static Function(String route)? _navigationCallback;
  static Function(String orderId, String technicianOrderId)?
      _techOrderDetailCallback;
  static Function(String id)? _orderDetailCallback;
  static Function(String complaintId)? _complaintDetailCallback;
  static Function(String complaintId)? _techComplaintDetailCallback;
  String? _lastHandledMessageId;

  UnifiedNotificationService({
    FirebaseMessaging? firebaseMessaging,
    FlutterLocalNotificationsPlugin? localNotificationsPlugin,
    StorageRepository? storageRepository,
    NotificationBloc? notificationBloc,
    TechnicianNotificationBloc? technicianNotificationBloc,
  })  : _firebaseMessaging = firebaseMessaging ?? FirebaseMessaging.instance,
        _localNotificationsPlugin =
            localNotificationsPlugin ?? FlutterLocalNotificationsPlugin(),
        _storageRepository =
            storageRepository ?? featureLocator<StorageRepository>(),
        _notificationBloc =
            notificationBloc ?? featureLocator<NotificationBloc>(),
        _technicianNotificationBloc = technicianNotificationBloc ??
            featureLocator<TechnicianNotificationBloc>();

  static void setNavigationCallback(Function(String route) callback) {
    _navigationCallback = callback;
  }

  static void setTechOrderDetailCallback(
      Function(String orderId, String technicianOrderId) callback) {
    _techOrderDetailCallback = callback;
  }

  static void setOrderDetailCallback(Function(String id) callback) {
    _orderDetailCallback = callback;
  }

  static void setComplaintDetailCallback(
      Function(String complaintId) callback) {
    _complaintDetailCallback = callback;
  }

  static void setTechComplaintDetailCallback(
      Function(String complaintId) callback) {
    _techComplaintDetailCallback = callback;
  }

  Future<void> initialize() async {
    await _requestPermissions();
    await _initializePlatformSettings();
    await _createNotificationChannel();
    await _setupMessageHandlers();
  }

  Future<void> _requestPermissions() async {
    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> _initializePlatformSettings() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _localNotificationsPlugin.initialize(
      settings,
      onDidReceiveNotificationResponse: (details) {
        if (details.payload != null && details.payload!.isNotEmpty) {
          try {
            final Map<String, dynamic> data = jsonDecode(details.payload!);
            final message = RemoteMessage(data: data);
            _handleNotificationClick(message);
          } catch (e) {
            debugPrint('Error decoding local notification payload: $e');
          }
        }
      },
    );
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingTopLevelHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
    final initial = await _firebaseMessaging.getInitialMessage();
    if (initial != null) {
      _handleNotificationClick(initial);
    }
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    try {
      final userType = _storageRepository.getProfileRole();
      _refreshNotificationData(userType);
      if (message.notification != null) {
        _showLocalNotification(message);
      }
    } catch (e) {
      debugPrint('Error handling foreground message: $e');
    }
  }

  Future<void> _handleNotificationClick(RemoteMessage message) async {
    try {
      if (message.messageId != null &&
          message.messageId == _lastHandledMessageId) {
        return;
      }
      _lastHandledMessageId = message.messageId;

      final userType = _storageRepository.getProfileRole();
      _refreshNotificationData(userType);
      _markAsReadByPayload(message, userType);
      _navigateByPayload(message, userType);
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

  _FcmPayload _parse(RemoteMessage m) {
    final top = Map<String, dynamic>.from(m.data);
    final info = _decodePossiblyEscapedJson(top['info']);
    final filter = _decodePossiblyEscapedJson((info ?? const {})['filter']) ??
        _decodePossiblyEscapedJson(top['filter']);
    final merged = _mergeShallow([top, info, filter]);
    final type = _pickFirst(merged, ['type', 'iconType', 'category', 'kind']);
    final route =
        _pickFirst(merged, ['route', 'screen', 'path', 'deeplink', 'link']);
    final orderId = _pickFirst(merged, ['orderId', 'order_id', 'order-id']);
    final techOrderId = _pickFirst(merged, [
      'orderTechnicianId',
      'orderTechnicianID',
      'orderTechId',
      'technicianOrderId',
      'order_technician_id',
      'order-technician-id'
    ]);
    final notificationId = _pickFirst(merged, [
      'notificationId',
      'notification_id',
      'notifId',
      'notiId',
      'id',
      '_id'
    ]);
    final transactionId = _pickFirst(
        merged, ['transactionId', 'transaction_id', 'transaction-id']);
    final complaintId = _pickFirst(
        merged, ['complaintId', 'complaint_id', 'complaint-id', 'complainId']);

    return _FcmPayload(
      type: type,
      route: route,
      orderId: orderId,
      techOrderId: techOrderId,
      notificationId: notificationId,
      transactionId: transactionId,
      complaintId: complaintId,
      raw: merged,
    );
  }

  void _markAsReadByPayload(RemoteMessage m, UserType userType) {
    final p = _parse(m);
    if (p.hasNotificationId) {
      final id = p.notificationId!;
      if (userType == UserType.technician) {
        _technicianNotificationBloc
            .add(MarkAsReadTechnicianNotificationEvent(id));
      } else {
        _notificationBloc.add(MarkAsReadNotificationEvent(id));
      }
      return;
    }
    if (userType == UserType.technician) {
      _technicianNotificationBloc.add(MarkAsReadTechnicianByContextEvent(
        orderId: p.orderId,
        techOrderId: p.techOrderId,
        type: p.type,
      ));
    } else {
      _notificationBloc.add(MarkAsReadByContextEvent(
        orderId: p.orderId,
        techOrderId: p.techOrderId,
        type: p.type,
      ));
    }
  }

  void _navigateByPayload(RemoteMessage m, UserType userType) {
    final p = _parse(m);
    final type = (p.type ?? 'unknown').toLowerCase();

    if (userType == UserType.technician) {
      switch (type) {
        case 'donhang':
        case 'xacnhandonhang':
        case 'huydonhang':
        case 'lich':
        case 'muacombo':
          if (p.orderId != null) {
            _techOrderDetailCallback?.call(p.orderId!, p.techOrderId ?? '');
            return;
          }
          break;
        case 'giaodich':
          if (p.transactionId != null) {
            _navigationCallback?.call(
                '/histories-transaction?transactionId=${p.transactionId!}');
            return;
          }
          break;
        case 'khieunai':
          if (p.complaintId != null) {
            _techComplaintDetailCallback?.call(p.complaintId!);
            return;
          }
          break;
        default:
          break;
      }
      _navigationCallback?.call('/technician-notification');
      return;
    }

    switch (type) {
      case 'donhang':
      case 'xacnhandonhang':
      case 'huydonhang':
      case 'lich':
      case 'muacombo':
        final id = p.orderId ?? p.techOrderId;
        if (id != null) {
          _orderDetailCallback?.call(id);
          return;
        }
        break;
      case 'giaodich':
        if (p.transactionId != null) {
          _navigationCallback?.call(
              '/histories-transaction?transactionId=${p.transactionId!}');
          return;
        }
        break;
      case 'khieunai':
        if (p.complaintId != null) {
          _complaintDetailCallback?.call(p.complaintId!);
          return;
        }
        break;
      default:
        break;
    }

    _navigationCallback?.call('/notification');
  }

  Future<void> _createNotificationChannel() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;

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

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = message.notification?.android;

    if (notification != null) {
      final String payload = jsonEncode(message.data);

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
            icon: android?.smallIcon ?? '@mipmap/ic_launcher',
          ),
          iOS: const DarwinNotificationDetails(
              presentAlert: true, presentBadge: true, presentSound: true),
        ),
        payload: payload,
      );
    }
  }

  @override
  Future<void> subscribeToTopic(String t) async {
    await _firebaseMessaging.subscribeToTopic(t);
  }

  @override
  Future<void> unsubscribeFromTopic(String t) async {
    await _firebaseMessaging.unsubscribeFromTopic(t);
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
Future<void> _firebaseMessagingTopLevelHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await setupLocator();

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
