import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/enums/status_notification.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

enum TechnicianNotificationType {
  donHang,
  xacNhanDonHang,
  lich,
  muaCombo,
  giaoDich,
  khieuNai,
  unknown,
}

TechnicianNotificationType technicianNotificationTypeFromStatus(StatusNotification status) {
  switch (status) {
    case StatusNotification.Order:
      return TechnicianNotificationType.donHang;
    case StatusNotification.ConfirmOrder:
      return TechnicianNotificationType.xacNhanDonHang;
    case StatusNotification.Schedule:
      return TechnicianNotificationType.lich;
    case StatusNotification.BuyCombo:
      return TechnicianNotificationType.muaCombo;
    case StatusNotification.Transaction:
      return TechnicianNotificationType.giaoDich;
    case StatusNotification.Complaint:
      return TechnicianNotificationType.khieuNai;
    default:
      return TechnicianNotificationType.unknown;
  }
}

extension TechnicianNotificationModelX on NotificationModel {
  TechnicianNotificationType get technicianType {
    if (labels.isNotEmpty) {
      return technicianNotificationTypeFromStatus(labels.first.status);
    }
    return TechnicianNotificationType.unknown;
  }

  String? get orderId => detail?['orderId'] as String?;
  String? get orderTechnicianId => detail?['orderTechnicianId'] as String?;
  String? get transactionId => detail?['transactionId'] as String?;
  String? get complaintId => detail?['complaintId'] as String?;

  Future<void> handleTechnicianNavigation(BuildContext context) async {
    final router = AutoRouter.of(context);
    switch (technicianType) {
      case TechnicianNotificationType.donHang:
      case TechnicianNotificationType.xacNhanDonHang:
      case TechnicianNotificationType.lich:
      case TechnicianNotificationType.muaCombo:
        final orderIdValue = orderId;
        final orderTechnicianIdValue = orderTechnicianId;
        if (orderIdValue != null && orderTechnicianIdValue != null) {
          router.push(TechnicianOrderDetailRoute(orderId: orderIdValue, technicianOrderId: orderTechnicianIdValue));
        }
        break;
      case TechnicianNotificationType.giaoDich:
        if (transactionId != null) {
          router.pushNamed('/histories-transaction?transactionId=$transactionId');
        }
        break;
      case TechnicianNotificationType.khieuNai:
        break;
      default:
        break;
    }
  }
} 