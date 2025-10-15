import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

class RealtimeNotificationService {
  final FirebaseDatabase database = FirebaseDatabase.instance;
  StreamSubscription<DatabaseEvent>? _notifyAddedSub;
  StreamSubscription<DatabaseEvent>? _notifyChangedSub;
  Timer? _cleanupTimer;
  late String userId;

  static const Duration kNewOrderTimeout = Duration(minutes: 5);

  DatabaseReference get _notifyRef => database.ref('notifications/$userId');

  RealtimeNotificationService._();
  static final RealtimeNotificationService _instance =
  RealtimeNotificationService._();
  factory RealtimeNotificationService() => _instance;

  void setUserId(String userId) {
    this.userId = userId;
  }

  void startListening(VoidCallback onNotification) {
    _notifyAddedSub?.cancel();
    _notifyChangedSub?.cancel();

    _notifyAddedSub = _notifyRef.onChildAdded.listen((event) async {
      final data = event.snapshot.value as Map?;
      final status = data?['status'] as String?;
      final est0 = (data?['estimateTime'] as num?)?.toInt() ?? 0;
      final ts = (data?['timestamp'] as num?)?.toInt();
      final now = DateTime.now().millisecondsSinceEpoch;

      int est = est0;
      if (est <= 0 && ts != null) {
        est = ts + kNewOrderTimeout.inMilliseconds;
      }

      if (status == 'CREATED' && est > 0 && est <= now) {
        await event.snapshot.ref.remove();
        return;
      }

      if (status == 'CREATED' && est > 0) {
        onNotification.call();
      }
    });

    _notifyChangedSub = _notifyRef.onChildChanged.listen((event) async {
      final data = event.snapshot.value as Map?;
      final status = data?['status'] as String?;
      final est0 = (data?['estimateTime'] as num?)?.toInt() ?? 0;
      final ts = (data?['timestamp'] as num?)?.toInt();
      final now = DateTime.now().millisecondsSinceEpoch;

      int est = est0;
      if (est <= 0 && ts != null) {
        est = ts + kNewOrderTimeout.inMilliseconds;
      }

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
    _notifyAddedSub?.cancel();
    _notifyChangedSub?.cancel();
    _notifyAddedSub = null;
    _notifyChangedSub = null;
    _stopAutoCleanup();
  }

  Future<Map<String, DateTime>> getCreatedNotifications() async {
    final ref = database.ref('notifications/$userId');
    final snapshot = await ref.orderByChild('status').equalTo('CREATED').get();
    if (!snapshot.exists) return {};

    final now = DateTime.now().millisecondsSinceEpoch;
    final expiredDeletes = <Future>[];
    final ordersMap = <String, DateTime>{};

    for (final child in snapshot.children) {
      final data = child.value as Map?;
      final id = data?['orderId'] as String? ?? '';
      if (id.isEmpty) continue;

      final est0 = (data?['estimateTime'] as num?)?.toInt() ?? 0;
      final ts = (data?['timestamp'] as num?)?.toInt();

      int est = est0;
      if (est <= 0 && ts != null) {
        est = ts + kNewOrderTimeout.inMilliseconds;
      }

      if (est <= 0) {
        continue;
      }

      if (est <= now) {
        expiredDeletes.add(child.ref.remove());
        continue;
      }

      ordersMap[id] = DateTime.fromMillisecondsSinceEpoch(est);
    }

    if (expiredDeletes.isNotEmpty) {
      await Future.wait(expiredDeletes);
    }
    return ordersMap;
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
    final ttlMs = kNewOrderTimeout.inMilliseconds;

    await notifyRef.set({
      'status': status,
      'type': type,
      'orderId': orderId,
      'timestamp': ServerValue.timestamp,
    });

    final tsSnap = await notifyRef.child('timestamp').get();
    final serverTs = (tsSnap.value as num?)?.toInt() ??
        DateTime.now().millisecondsSinceEpoch;

    final estimateTime = serverTs + ttlMs;

    await notifyRef.update({
      'estimateTime': estimateTime,
      'ttlMs': ttlMs,
    });

    unawaited(_creatorSideExpiryFallback(notifyRef, estimateTime));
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
      final ttlMs = kNewOrderTimeout.inMilliseconds;
      await n.set({
        'status': status,
        'type': 'ORDER',
        'orderId': orderId,
        'timestamp': ServerValue.timestamp,
      });
      final tsSnap = await n.child('timestamp').get();
      final serverTs = (tsSnap.value as num?)?.toInt() ??
          DateTime.now().millisecondsSinceEpoch;
      final estimateTime = serverTs + ttlMs;
      await n.update({
        'estimateTime': estimateTime,
        'ttlMs': ttlMs,
      });
      unawaited(_creatorSideExpiryFallback(n, estimateTime));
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
    final snap = await ref.get();
    if (!snap.exists) return;

    final tasks = <Future>[];
    for (final c in snap.children) {
      final data = c.value as Map?;
      final status = data?['status'] as String?;
      if (status != 'CREATED') continue;

      final est0 = (data?['estimateTime'] as num?)?.toInt() ?? 0;
      final ts = (data?['timestamp'] as num?)?.toInt();

      int est = est0;
      if (est <= 0 && ts != null) {
        est = ts + kNewOrderTimeout.inMilliseconds;
      }

      if (est > 0 && est <= now) {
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

  Future<void> _creatorSideExpiryFallback(
      DatabaseReference ref, int est) async {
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
      if (status == 'CREATED' &&
          estNow <= DateTime.now().millisecondsSinceEpoch) {
        await ref.remove();
      }
    });
  }

  Future<void> attachTechOrderIdToNotification({
    required String technicianId,
    required String orderId,
    required String technicianOrderId,
  }) async {
    final ref = database.ref('notifications/$technicianId');
    final snap = await ref.orderByChild('orderId').equalTo(orderId).get();
    if (!snap.exists) return;
    final tasks = <Future>[];
    for (final c in snap.children) {
      tasks.add(c.ref.update({'technicianOrderId': technicianOrderId}));
    }
    if (tasks.isNotEmpty) {
      await Future.wait(tasks);
    }
  }

  Future<void> cancelByClientForTech({
    required String technicianId,
    required String orderId,
  }) async {
    final ref = database.ref('notifications/$technicianId');
    final snap = await ref.get();
    if (!snap.exists) return;

    final tasks = <Future>[];
    for (final c in snap.children) {
      final data = c.value as Map?;
      final id = data?['orderId'] as String? ?? '';
      if (id != orderId) continue;

      final status = data?['status'] as String?;
      if (status == 'CREATED') {
        tasks.add(c.ref.remove());
      } else {
        tasks.add(c.ref.update({'status': 'CANCELLED'}));
      }
    }
    if (tasks.isNotEmpty) {
      await Future.wait(tasks);
    }
  }

  Future<void> cancelByClientForMany({
    required List<String> technicianIds,
    required String orderId,
  }) async {
    if (technicianIds.isEmpty) return;
    await Future.wait(technicianIds.map((t) =>
        cancelByClientForTech(technicianId: t, orderId: orderId)));
  }
}
