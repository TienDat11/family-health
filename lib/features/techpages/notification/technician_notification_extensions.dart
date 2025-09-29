import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/enums/status_notification.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

enum TechnicianNotificationType {
  tinNhan,
  donHang,
  xacNhanDonHang,
  huyDonHang,
  lich,
  muaCombo,
  giaoDich,
  khieuNai,
  suaChua,
  danhGia,
  xetDuyet,
  dangKyMoi,
  ctvKtvMoi,
  unknown,
}

TechnicianNotificationType technicianNotificationTypeFromStatus(
    StatusNotification status) {
  switch (status) {
    case StatusNotification.Chat:
      return TechnicianNotificationType.tinNhan;
    case StatusNotification.Order:
      return TechnicianNotificationType.donHang;
    case StatusNotification.ConfirmOrder:
      return TechnicianNotificationType.xacNhanDonHang;
    case StatusNotification.CancelOrder:
      return TechnicianNotificationType.huyDonHang;
    case StatusNotification.Schedule:
      return TechnicianNotificationType.lich;
    case StatusNotification.BuyCombo:
      return TechnicianNotificationType.muaCombo;
    case StatusNotification.Transaction:
      return TechnicianNotificationType.giaoDich;
    case StatusNotification.Complaint:
      return TechnicianNotificationType.khieuNai;
    case StatusNotification.Repair:
      return TechnicianNotificationType.suaChua;
    case StatusNotification.Rating:
      return TechnicianNotificationType.danhGia;
    case StatusNotification.Approval:
      return TechnicianNotificationType.xetDuyet;
    case StatusNotification.NewSignUp:
      return TechnicianNotificationType.dangKyMoi;
    case StatusNotification.NewCtvKtv:
      return TechnicianNotificationType.ctvKtvMoi;
    case StatusNotification.LiveStream:
    case StatusNotification.LuckyNumber:
    case StatusNotification.Unknown:
      return TechnicianNotificationType.unknown;
  }
}

extension TechnicianNotificationModelX on NotificationModel {
  TechnicianNotificationType get technicianType => labels.isNotEmpty
      ? technicianNotificationTypeFromStatus(labels.first.status)
      : TechnicianNotificationType.unknown;

  String? get orderId => detail?['orderId'] as String?;
  String? get orderTechnicianId {
    final v = detail?['orderTechnicianId'];
    if (v is String) return v;
    if (v is Map<String, dynamic>) return v['_id'] as String?;
    return null;
  }

  String? get transactionId => detail?['transactionId'] as String?;
  String? get complaintId => detail?['complaintId'] as String?;

  Future<bool> handleTechnicianNavigation(BuildContext context) async {
    final router = AutoRouter.of(context);

    switch (technicianType) {
      case TechnicianNotificationType.donHang:
      case TechnicianNotificationType.xacNhanDonHang:
      case TechnicianNotificationType.huyDonHang:
      case TechnicianNotificationType.lich:
      case TechnicianNotificationType.muaCombo:
        final oid = orderId;
        final tid = orderTechnicianId;
        if (oid != null && tid != null) {
          router.push(
              TechnicianOrderDetailRoute(orderId: oid, technicianOrderId: tid));
          return true;
        } else if (oid != null) {
          router.push(
              TechnicianOrderDetailRoute(orderId: oid, technicianOrderId: ''));
          return true;
        }
        return false;

      case TechnicianNotificationType.giaoDich:
        if (transactionId != null) {
          router
              .pushNamed('/histories-transaction?transactionId=$transactionId');
          return true;
        }
        return false;

      case TechnicianNotificationType.khieuNai:
        if (complaintId != null) {
          router.push(TechnicianComplainDetailRoute(complainId: complaintId!));
          return true;
        }
        return false;

      case TechnicianNotificationType.tinNhan:
      case TechnicianNotificationType.suaChua:
      case TechnicianNotificationType.danhGia:
      case TechnicianNotificationType.xetDuyet:
      case TechnicianNotificationType.dangKyMoi:
      case TechnicianNotificationType.ctvKtvMoi:
      case TechnicianNotificationType.unknown:
        return false;
    }
  }
}
