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

class MonthComboOrderParams {
  final String clientId;
  final String addressId;
  final String? userBankId;
  final bool isCashPayment;
  final String? note;
  final List<MonthComboEntryParams> listOrderMonthCombo;
  final bool onWeb;

  MonthComboOrderParams({
    required this.clientId,
    required this.addressId,
    this.userBankId,
    required this.isCashPayment,
    this.note,
    required this.listOrderMonthCombo,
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
      'listOrderMonthCombo': listOrderMonthCombo.map((e) => e.toJson()).toList(),
    });
    LogUtils.d('[MonthComboOrderParams] ${jsonEncode(jsonData)}');
    return jsonData;
  }
}

class MonthComboEntryParams {
  final String monthComboId;
  final String? voucherId;
  final String serviceId;
  final String serviceTypeId;
  final List<MonthComboPackageItemParams> listOrderComboPackage;

  MonthComboEntryParams({
    required this.monthComboId,
    this.voucherId,
    required this.serviceId,
    required this.serviceTypeId,
    required this.listOrderComboPackage,
  });

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'monthComboId': monthComboId,
      'voucherId': voucherId,
      "serviceId": serviceId,
      "serviceTypeId": serviceTypeId,
      'listOrderComboPackage':
      listOrderComboPackage.map((e) => e.toJson()).toList(),
    });
  }
}

class MonthComboPackageItemParams {
  final String comboPackageId;

  MonthComboPackageItemParams({required this.comboPackageId});

  Map<String, dynamic> toJson() {
    return _cleanMap({
      'comboPackageId': comboPackageId,
    });
  }
}
