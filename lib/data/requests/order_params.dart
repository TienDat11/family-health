import 'dart:convert';

import 'package:glasses/shared/utils/log_utils.dart';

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
    final jsonData = {
      'clientId': clientId,
      'addressId': addressId,
      'userBankId': userBankId,
      'isCashPayment': isCashPayment,
      'note': note,
      'listOrderPackage': orderPackages.map((e) => e.toJson()).toList(),
      'listOrderMonthCombo': orderMonthCombos.map((e) => e.toJson()).toList(),
      'onWeb': onWeb,
    };

    LogUtils.d('OrderParams.toJson: ${jsonEncode(jsonData)}');

    return jsonData;
  }
}

class OrderPackageParams {
  final String packageId;
  final bool isNumberLucky;
  final String? voucherId;
  final List<OrderServiceParams> orderServices;

  OrderPackageParams({
    required this.packageId,
    this.isNumberLucky = true,
    this.voucherId,
    this.orderServices = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'packageId': packageId,
      'isNumberLucky': isNumberLucky,
      'voucherId': voucherId,
      'listOrderService': orderServices.map((e) {
        return e.toJson();
      }).toList(),
    };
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
    return {
      'serviceId': serviceId,
      'listOrderServiceType': orderServiceTypes.map((e) => e.toJson()).toList(),
    };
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
    this.isAddSurcharge,
    required this.quantity,
    this.listOrderTechnician,
  });

  Map<String, dynamic> toJson() {
    return {
      'serviceTypeId': serviceTypeId,
      'comboPackageId': comboPackageId,
      'quantity': quantity,
      'isAddSurcharge': isAddSurcharge,
      'listOrderTechnician': listOrderTechnician?.map((e) {
        return e.toJson();
      }).toList(),
    };
  }
}

class OrderServiceTechnicianParams {
  final DateTime schedule;
  final String serveTime;
  final String? technicianId;

  OrderServiceTechnicianParams({
    required this.schedule,
    required this.serveTime,
    this.technicianId,
  });

  Map<String, dynamic> toJson() {
    return {
      'schedule': schedule.toIso8601String(),
      'serveTime': serveTime,
      'technicianId': technicianId,
    };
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
    return {
      'monthComboId': monthComboId,
      'listOrderComboPackage': orderComboPackages.map((e) {
        return e.toJson();
      }).toList(),
    };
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
    return {
      'serviceTypeId': serviceTypeId,
      'comboPackageId': comboPackageId,
      'quantity': quantity,
    };
  }
}
