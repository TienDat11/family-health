class OrderParams {
  final DateTime schedule;
  final String? serveTime;
  final String clientId;
  final String addressId;
  final String? userBankId;
  final bool isCashPayment;
  final String? note;
  final List<OrderServiceParams> orderServices;
  final List<OrderMonthComboParams> orderMonthCombos;
  final List<OrderVoucherParams> orderVouchers;

  OrderParams({
    required this.schedule,
    this.serveTime,
    required this.clientId,
    required this.addressId,
    this.userBankId,
    required this.isCashPayment,
    this.note,
    this.orderServices = const [],
    this.orderMonthCombos = const [],
    this.orderVouchers = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'schedule': schedule.toIso8601String(),
      'serveTime': serveTime,
      'clientId': clientId,
      'addressId': addressId,
      'userBankId': userBankId,
      'isCashPayment': isCashPayment,
      'note': note,
      'listOrderService': orderServices.map((e) {
        return e.toJson();
      }).toList(),
      'listOrderMonthCombo': orderMonthCombos.map((e) {
        return e.toJson();
      }).toList(),
      'listOrderVoucher': orderVouchers.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderServiceParams {
  final String serviceId;
  final List<OrderTechnicianParams> orderTechnicians;
  final List<OrderServiceTypeParams> orderServiceTypes;

  OrderServiceParams({
    required this.serviceId,
    this.orderTechnicians = const [],
    this.orderServiceTypes = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'serviceId': serviceId,
      'listOrderTechnician': orderTechnicians.map((e) {
        return e.toJson();
      }).toList(),
      'listOrderServiceType': orderServiceTypes.map((e) {
        return e.toJson();
      }).toList(),
    };
  }
}

class OrderTechnicianParams {
  final String technicianId;

  OrderTechnicianParams({required this.technicianId});

  Map<String, dynamic> toJson() {
    return {
      'technicianId': technicianId,
    };
  }
}

class OrderServiceTypeParams {
  final String? serviceTypeId;
  final String? comboPackageId;
  final int quantity;

  OrderServiceTypeParams({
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
  final String serviceTypeId;
  final String comboPackageId;
  final int quantity;

  OrderComboPackageParams({
    required this.serviceTypeId,
    required this.comboPackageId,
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

class OrderVoucherParams {
  final String voucherId;

  OrderVoucherParams({required this.voucherId});

  Map<String, dynamic> toJson() {
    return {
      'voucherId': voucherId,
    };
  }
}
