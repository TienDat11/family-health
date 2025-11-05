import 'dart:convert';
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
  final Map<String, dynamic> raw;
  _FcmPayload({
    this.type,
    this.route,
    this.orderId,
    this.techOrderId,
    this.notificationId,
    required this.raw,
  });
  bool get isDonHang => (type ?? '').toLowerCase() == 'donhang';
  bool get hasNotificationId => _clean(notificationId) != null;
}

class NotificationService implements INotificationNavigationService {
  final FirebaseMessaging _firebaseMessaging;
  final StorageRepository _storageRepository;
  final NotificationBloc _notificationBloc;
  final TechnicianNotificationBloc _technicianNotificationBloc;

  static Function(String route)? _navigationCallback;
  static Function(String orderId, String technicianOrderId)?
      _techOrderDetailCallback;
  static Function(String id)? _orderDetailCallback;

  NotificationService({
    FirebaseMessaging? firebaseMessaging,
    StorageRepository? storageRepository,
    NotificationBloc? notificationBloc,
    TechnicianNotificationBloc? technicianNotificationBloc,
  })  : _firebaseMessaging = firebaseMessaging ?? FirebaseMessaging.instance,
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

  Future<void> initialize() async {
    await _requestPermissions();
    await _setupMessageHandlers();
  }

  Future<void> _requestPermissions() async {
    await _firebaseMessaging.requestPermission(
        alert: true, badge: true, sound: true);
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationClick);
    final initial = await _firebaseMessaging.getInitialMessage();
    if (initial != null) {
      final userType = _storageRepository.getProfileRole();
      _refreshNotificationData(userType);
      _markAsReadByPayload(initial, userType);
      _navigateByPayloadOrRole(initial, userType);
    }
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
      _markAsReadByPayload(message, userType);
      _navigateByPayloadOrRole(message, userType);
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
    return _FcmPayload(
      type: type,
      route: route,
      orderId: orderId,
      techOrderId: techOrderId,
      notificationId: notificationId,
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

  void _navigateByPayloadOrRole(RemoteMessage m, UserType userType) {
    final p = _parse(m);
    if (userType == UserType.technician) {
      if (p.isDonHang && p.orderId != null) {
        final tid = p.techOrderId ?? '';
        _techOrderDetailCallback?.call(p.orderId!, tid);
        return;
      }
      _navigationCallback?.call('/technician-notification');
      return;
    }
    if (p.isDonHang) {
      final id = p.orderId ?? p.techOrderId;
      if (id != null) {
        _orderDetailCallback?.call(id);
        return;
      }
    }
    if (p.route != null && p.route!.isNotEmpty) {
      _navigationCallback?.call(p.route!);
      return;
    }
    _navigationCallback?.call('/notification');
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
