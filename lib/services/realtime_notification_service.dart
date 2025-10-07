import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

class RealtimeNotificationService {
  final FirebaseDatabase database = FirebaseDatabase.instance;
  StreamSubscription<DatabaseEvent>? _notifySubscription;
  Timer? _cleanupTimer;
  late String userId;

  DatabaseReference get _notifyRef => database.ref('notifications/$userId');

  RealtimeNotificationService._();
  static final RealtimeNotificationService _instance = RealtimeNotificationService._();
  factory RealtimeNotificationService() => _instance;

  void setUserId(String userId) {
    this.userId = userId;
  }

  void startListening(VoidCallback onNotification) {
    _notifySubscription?.cancel();
    _notifySubscription = _notifyRef.onChildAdded.listen((event) async {
      final data = event.snapshot.value as Map?;
      final status = data?['status'] as String?;
      final est = (data?['estimateTime'] as num?)?.toInt() ?? 0;
      final now = DateTime.now().millisecondsSinceEpoch;

      if (status == 'CREATED' && est > 0 && est <= now) {
        await event.snapshot.ref.remove();
        return;
      }
      onNotification.call();
    });

    _startAutoCleanup();
    unawaited(cleanupExpiredCreated());
  }

  void stopListening() {
    _notifySubscription?.cancel();
    _notifySubscription = null;
    _stopAutoCleanup();
  }

  Future<List<String>> getCreatedNotifications() async {
    final ref = database.ref('notifications/$userId');
    final snapshot = await ref.orderByChild('status').equalTo('CREATED').get();
    if (!snapshot.exists) return [];

    final now = DateTime.now().millisecondsSinceEpoch;
    final expiredDeletes = <Future>[];
    final ids = <String>[];

    for (final child in snapshot.children) {
      final data = child.value as Map?;
      final est = (data?['estimateTime'] as num?)?.toInt() ?? 0;
      if (est > 0 && est <= now) {
        expiredDeletes.add(child.ref.remove());
        continue;
      }
      final id = data?['orderId'] as String? ?? '';
      if (id.isNotEmpty) ids.add(id);
    }

    if (expiredDeletes.isNotEmpty) {
      await Future.wait(expiredDeletes);
    }
    return ids;
  }

  Future<void> acknowledgeNotifications(List<String> orderIds) async {
    if (orderIds.isEmpty) return;
    final ref = database.ref('notifications/$userId');
    final snap = await ref.orderByChild('status').equalTo('CREATED').get();
    if (!snap.exists) return;
    final tasks = <Future>[];
    for (final c in snap.children) {
      final data = c.value as Map?;
      final id = data?['orderId'] as String? ?? '';
      if (id.isNotEmpty && orderIds.contains(id)) {
        tasks.add(c.ref.update({'status': 'RECEIVED'}));
      }
    }
    await Future.wait(tasks);
  }

  Future<void> acknowledgeOne(String orderId) async {
    if (orderId.isEmpty) return;
    final ref = database.ref('notifications/$userId');
    final snap = await ref.get();
    if (!snap.exists) return;
    for (final c in snap.children) {
      final data = c.value as Map?;
      final id = data?['orderId'] as String? ?? '';
      if (id == orderId) {
        await c.ref.update({'status': 'RECEIVED'});
      }
    }
  }

  Future<void> _emit({
    required String targetUserId,
    required String status,
    required String type,
    required String orderId,
  }) async {
    final notifyRef = database.ref('notifications/$targetUserId').push();
    final ttlMs = const Duration(minutes: 5).inMilliseconds;

    await notifyRef.set({
      'status': status,
      'type': type,
      'orderId': orderId,
      'timestamp': ServerValue.timestamp,
    });

    final tsSnap = await notifyRef.child('timestamp').get();
    final serverTs = (tsSnap.value as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch;

    await notifyRef.update({
      'estimateTime': serverTs + ttlMs,
      'ttlMs': ttlMs,
    });

    unawaited(_creatorSideExpiryFallback(notifyRef, serverTs + ttlMs));
  }

  Future<void> createOrder({
    required String technicianId,
    required String orderId,
  }) {
    return _emit(
      targetUserId: technicianId,
      status: "CREATED",
      type: "ORDER",
      orderId: orderId,
    );
  }

  Future<void> receiveOrder({
    required String technicianId,
    required String orderId,
  }) {
    return _emit(
      targetUserId: technicianId,
      status: "RECEIVED",
      type: "ORDER",
      orderId: orderId,
    );
  }

  Future<void> _setStatusForOrder({
    required String technicianId,
    required String orderId,
    required String status,
  }) async {
    final ref = database.ref('notifications/$technicianId');
    final snap = await ref.get();
    bool updated = false;
    if (snap.exists) {
      for (final c in snap.children) {
        final data = c.value as Map?;
        final id = data?['orderId'] as String? ?? '';
        if (id == orderId) {
          await c.ref.update({'status': status});
          updated = true;
        }
      }
    }
    if (!updated) {
      final n = ref.push();
      await n.set({
        'status': status,
        'type': 'ORDER',
        'orderId': orderId,
        'timestamp': ServerValue.timestamp,
      });
      final tsSnap = await n.child('timestamp').get();
      final serverTs = (tsSnap.value as num?)?.toInt() ?? DateTime.now().millisecondsSinceEpoch;
      await n.update({
        'estimateTime': serverTs + const Duration(minutes: 5).inMilliseconds,
        'ttlMs': const Duration(minutes: 5).inMilliseconds,
      });
      unawaited(_creatorSideExpiryFallback(n, serverTs + const Duration(minutes: 5).inMilliseconds));
    }
  }

  Future<void> acceptOrder({
    required String technicianId,
    required String orderId,
  }) {
    return _setStatusForOrder(
      technicianId: technicianId,
      orderId: orderId,
      status: 'ACCEPTED',
    );
  }

  Future<void> rejectOrder({
    required String technicianId,
    required String orderId,
  }) {
    return _setStatusForOrder(
      technicianId: technicianId,
      orderId: orderId,
      status: 'REJECTED',
    );
  }

  Future<void> cleanupExpiredCreated() async {
    final ref = database.ref('notifications/$userId');
    final now = DateTime.now().millisecondsSinceEpoch;
    final snap = await ref.orderByChild('estimateTime').endAt(now).get();
    if (!snap.exists) return;

    final tasks = <Future>[];
    for (final c in snap.children) {
      final data = c.value as Map?;
      if (data?['status'] == 'CREATED') {
        tasks.add(c.ref.remove());
      }
    }
    if (tasks.isNotEmpty) {
      await Future.wait(tasks);
    }
  }

  void _startAutoCleanup() {
    _cleanupTimer?.cancel();
    _cleanupTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      unawaited(cleanupExpiredCreated());
    });
  }

  void _stopAutoCleanup() {
    _cleanupTimer?.cancel();
    _cleanupTimer = null;
  }

  Future<void> _creatorSideExpiryFallback(DatabaseReference ref, int est) async {
    final delayMs = est - DateTime.now().millisecondsSinceEpoch;
    if (delayMs <= 0) {
      final s = await ref.get();
      final m = s.value as Map?;
      if ((m?['status'] as String?) == 'CREATED') {
        await ref.remove();
      }
      return;
    }
    Timer(Duration(milliseconds: delayMs), () async {
      final s = await ref.get();
      final m = s.value as Map?;
      final status = m?['status'] as String?;
      final estNow = (m?['estimateTime'] as num?)?.toInt() ?? 0;
      if (status == 'CREATED' && estNow <= DateTime.now().millisecondsSinceEpoch) {
        await ref.remove();
      }
    });
  }
}
