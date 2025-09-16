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
}
