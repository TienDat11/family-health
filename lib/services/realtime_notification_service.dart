import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

class RealtimeNotificationService {
  final FirebaseDatabase database = FirebaseDatabase.instance;
  StreamSubscription<DatabaseEvent>? _notifySubscription;
  late String userId;

  DatabaseReference get _notifyRef => database.ref('notifications/$userId');

  RealtimeNotificationService._();
  static final RealtimeNotificationService _instance =
      RealtimeNotificationService._();
  factory RealtimeNotificationService() => _instance;

  void setUserId(String userId) {
    this.userId = userId;
  }

  void startListening(VoidCallback onNotification) {
    _notifySubscription?.cancel();
    _notifySubscription = _notifyRef.onChildAdded.listen((event) async {
      onNotification.call();
    });
  }

  Future<List<String>> getCreatedNotifications() async {
    final ref = FirebaseDatabase.instance.ref('notifications/$userId');
    final snapshot = await ref.orderByChild('status').equalTo('CREATED').get();
    if (!snapshot.exists) return [];
    return snapshot.children
        .map((child) {
          final data = child.value as Map?;
          return data?['orderId'] as String? ?? '';
        })
        .where((id) => id.isNotEmpty)
        .toList();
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

  void stopListening() {
    _notifySubscription?.cancel();
    _notifySubscription = null;
  }

  Future<void> _emit({
    required String targetUserId,
    required String status,
    required String type,
    required String orderId,
  }) async {
    final notifyRef = database.ref('notifications/$targetUserId').push();
    await notifyRef.set({
      'status': status,
      'type': type,
      'orderId': orderId,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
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
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      });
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
}
