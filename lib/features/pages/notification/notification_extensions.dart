import 'package:glasses/data/models/notification_model.dart';
import 'package:glasses/domain/enums/status_notification.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/order_technician_model.dart';

enum NotificationType {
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
  truyenHinhTrucTiep,
  trungThuongSoMayMan,
  unknown,
}

NotificationType notificationTypeFromStatus(StatusNotification status) {
  switch (status) {
    case StatusNotification.Chat:
      return NotificationType.tinNhan;
    case StatusNotification.Order:
      return NotificationType.donHang;
    case StatusNotification.ConfirmOrder:
      return NotificationType.xacNhanDonHang;
    case StatusNotification.CancelOrder:
      return NotificationType.huyDonHang;
    case StatusNotification.Schedule:
      return NotificationType.lich;
    case StatusNotification.BuyCombo:
      return NotificationType.muaCombo;
    case StatusNotification.Transaction:
      return NotificationType.giaoDich;
    case StatusNotification.Complaint:
      return NotificationType.khieuNai;
    case StatusNotification.Repair:
      return NotificationType.suaChua;
    case StatusNotification.Rating:
      return NotificationType.danhGia;
    case StatusNotification.Approval:
      return NotificationType.xetDuyet;
    case StatusNotification.NewSignUp:
      return NotificationType.dangKyMoi;
    case StatusNotification.NewCtvKtv:
      return NotificationType.ctvKtvMoi;
    case StatusNotification.LiveStream:
      return NotificationType.truyenHinhTrucTiep;
    case StatusNotification.LuckyNumber:
      return NotificationType.trungThuongSoMayMan;
    case StatusNotification.Unknown:
      return NotificationType.unknown;
  }
}

class OrderTechnicianIdOrModel {
  final OrderTechnicianModel? model;
  final String? id;

  OrderTechnicianIdOrModel._({this.model, this.id});

  factory OrderTechnicianIdOrModel.fromJson(dynamic json) {
    if (json is String) {
      return OrderTechnicianIdOrModel._(id: json);
    } else if (json is Map<String, dynamic>) {
      return OrderTechnicianIdOrModel._(
        model: OrderTechnicianModel.fromJson(json),
      );
    } else {
      return OrderTechnicianIdOrModel._();
    }
  }

  dynamic toJson() {
    if (model != null) {
      return model!.toJson();
    }
    return id;
  }
}

class OrderTechnicianIdOrModelConverter
    implements JsonConverter<OrderTechnicianIdOrModel?, dynamic> {
  const OrderTechnicianIdOrModelConverter();

  @override
  OrderTechnicianIdOrModel? fromJson(dynamic json) =>
      OrderTechnicianIdOrModel.fromJson(json);

  @override
  dynamic toJson(OrderTechnicianIdOrModel? object) => object?.toJson();
}

extension NotificationModelX on NotificationModel {
  NotificationType get type =>
      labels.isNotEmpty ? notificationTypeFromStatus(labels.first.status) : NotificationType.unknown;

  String? get orderId => detail?['orderId'] as String?;
  String? get orderTechnicianId {
    final value = detail?['orderTechnicianId'];
    if (value is String) return value;
    if (value is Map<String, dynamic>) return value['_id'] as String?;
    return null;
  }

  OrderTechnicianModel? get orderTechnicianModel {
    final value = detail?['orderTechnicianId'];
    if (value is Map<String, dynamic>) {
      return OrderTechnicianModel.fromJson(value);
    }
    return null;
  }

  String? get transactionId => detail?['transactionId'] as String?;
  String? get complaintId => detail?['complaintId'] as String?;
  String? get liveStreamUrl => detail?['liveStreamUrl'] as String?;
  String? get liveStreamPlatform => detail?['platform'] as String?;

  Future<bool> handleNavigation(BuildContext context) async {
    final router = AutoRouter.of(context);

    switch (type) {
      case NotificationType.donHang:
      case NotificationType.xacNhanDonHang:
      case NotificationType.huyDonHang:
      case NotificationType.lich:
      case NotificationType.muaCombo:
        final id = orderId ?? orderTechnicianId;
        if (id != null) {
          router.push(OrderDetailRoute(id: id));
          return true;
        }
        return false;

      case NotificationType.giaoDich:
        if (transactionId != null) {
          router.pushNamed('/histories-transaction?transactionId=$transactionId');
          return true;
        }
        return false;

      case NotificationType.khieuNai:
        if(complaintId != null) {
          router.push(ComplainDetailRoute(id: complaintId!));
          return true;
        }
        return false;

    // Live stream & Số may mắn (TODO)
      case NotificationType.truyenHinhTrucTiep:
      // if (liveStreamUrl != null) router.push(WebViewRoute(url: liveStreamUrl!));
        return false;
      case NotificationType.trungThuongSoMayMan:
      // router.push(LuckyNumberRoute(...));
        return false;

      case NotificationType.tinNhan:
      case NotificationType.suaChua:
      case NotificationType.danhGia:
      case NotificationType.xetDuyet:
      case NotificationType.dangKyMoi:
      case NotificationType.ctvKtvMoi:
      case NotificationType.unknown:
        return false;
    }
  }
}

