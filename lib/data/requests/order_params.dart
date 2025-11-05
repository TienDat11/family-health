import 'dart:convert';
import 'package:glasses/shared/utils/log_utils.dart';

Map<String, dynamic> _cleanMap(Map<String, dynamic> map) {
  final result = <String, dynamic>{};
  map.forEach((k, v) {
    if (v == null) return;
    if (v is Map<String, dynamic>) {
      final cleaned = _cleanMap(v);
      if (cleaned.isNotEmpty) result[k] = cleaned;
    } else if (v is List) {
      final cleanedList = v.map((e) {
        if (e is Map<String, dynamic>) return _cleanMap(e);
        return e;
      }).where((e) {
        if (e is Map<String, dynamic>) return e.isNotEmpty;
        return e != null;
      }).toList();
      result[k] = cleanedList;
    } else {
      result[k] = v;
    }
  });
  return result;
}

String _formatYmd(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

class OrderParams {
  final String clientId;
  final String addressId;
  final String? userBankId;
  final bool isCashPayment;
  final String? note;
  final List<OrderPackageParams> orderPackages;
  final List<OrderMonthComboParams> orderMonthCombos;
  final bool onWeb;

  OrderParams({
    required this.clientId,
    required this.addressId,
    this.userBankId,
    required this.isCashPayment,
    this.note,
    this.orderPackages = const [],
    this.orderMonthCombos = const [],
    this.onWeb = false,
  });

  Map<String, dynamic> toJson() {
    final jsonData = _cleanMap({
      'onWeb': onWeb,
      'clientId': clientId,
      'addressId': addressId,
      'userBankId': userBankId,
      'isCashPayment': isCashPayment,
      'note': note,
      'listOrderMonthCombo': orderMonthCombos.map((e) => e.toJson()).toList(),
      'listOrderPackage': orderPackages.map((e) => e.toJson()).toList(),
    });

    LogUtils.d('OrderParams.toJson: ${jsonEncode(jsonData)}');
    return jsonData;
  }
}

class OrderPackageParams {
  final String packageId;
  final bool isNumberLucky;
  final String? voucherId;
  final String? orderMonthComboId;
  final List<OrderServiceParams> orderServices;

  OrderPackageParams({
    required this.packageId,
    this.isNumberLucky = false,
    this.voucherId,
    this.orderMonthComboId,
    this.orderServices = const [],
  });

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'packageId': packageId,
      'isNumberLucky': isNumberLucky,
      'voucherId': voucherId,
      'orderMonthComboId': orderMonthComboId,
      'listOrderService': orderServices.map((e) => e.toJson()).toList(),
    });
  }
}

class OrderServiceParams {
  final String serviceId;
  final List<OrderServiceTypeParams> orderServiceTypes;

  OrderServiceParams({
    required this.serviceId,
    this.orderServiceTypes = const [],
  });

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'serviceId': serviceId,
      'listOrderServiceType': orderServiceTypes.map((e) => e.toJson()).toList(),
    });
  }
}

class OrderServiceTypeParams {
  final String? serviceTypeId;
  final String? comboPackageId;
  final int quantity;
  final bool? isAddSurcharge;
  final List<OrderServiceTechnicianParams>? listOrderTechnician;

  OrderServiceTypeParams({
    this.serviceTypeId,
    this.comboPackageId,
    required this.quantity,
    this.isAddSurcharge,
    this.listOrderTechnician,
  });

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'serviceTypeId': serviceTypeId,
      'comboPackageId': comboPackageId,
      'quantity': quantity,
      'isAddSurcharge': isAddSurcharge,
      'listOrderTechnician':
          listOrderTechnician?.map((e) => e.toJson()).toList(),
    });
  }
}

class OrderServiceTechnicianParams {
  final DateTime schedule;
  final String serveTime;
  final double? currentLat;
  final double? currentLon;
  final bool isBookingNow;
  final String? technicianId;

  OrderServiceTechnicianParams({
    required this.schedule,
    required this.serveTime,
    required this.isBookingNow,
    this.currentLat,
    this.currentLon,
    this.technicianId,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'schedule': _formatYmd(schedule),
      'serveTime': serveTime,
      'current_lat': currentLat,
      'current_lon': currentLon,
      'isBookingNow': isBookingNow,
      'technicianId': technicianId,
    };
    return _cleanMap(map);
  }
}

class OrderMonthComboParams {
  final String monthComboId;
  final List<OrderComboPackageParams> orderComboPackages;

  OrderMonthComboParams({
    required this.monthComboId,
    this.orderComboPackages = const [],
  });

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'monthComboId': monthComboId,
      'listOrderComboPackage':
          orderComboPackages.map((e) => e.toJson()).toList(),
    });
  }
}

class OrderComboPackageParams {
  final String? serviceTypeId;
  final String? comboPackageId;
  final int quantity;

  OrderComboPackageParams({
    this.serviceTypeId,
    this.comboPackageId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'serviceTypeId': serviceTypeId,
      'comboPackageId': comboPackageId,
      'quantity': quantity,
    });
  }
}
