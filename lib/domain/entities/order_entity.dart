import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/history_entity.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/order_payment_entity.dart';
import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/domain/entities/package_entity.dart'; // Import PackageEntity
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/shared/utils/log_utils.dart';

enum OrderComboVariant { v1_legacy, v2_flat }

class OrderEntity {
  final String id;
  final String orderCode;
  final String title;
  final OrderStatus status;
  final String? statusRaw;
  final UserModel? client;
  final CartType type;
  final DateTime orderDate;
  final List<String> technicianIds;
  final bool isCashPayment;
  final bool isPayment;
  final int total;
  final int? deposit;
  final int? technicianAmount;
  final AddressEntity? address;
  final ComboEntity? combo;
  final PackageComboEntity? comboPackage;
  final List<PackageComboEntity>? comboPackages;
  final List<OrderPackageServiceEntity>? services;
  final List<LuckyNumberEntity>? luckyNumbers;
  final VoucherEntity? voucher;
  final String? cancelReason;
  final OrderComboVariant? comboVariant;
  final String? comboStatusRaw;
  final int? usageTimeMinutes;
  final int? numberUsage;
  final int? numberUsageRemaining;
  final int? giveMore;
  final DateTime? expireDate;
  final OrderPaymentEntity? payment;
  final List<JourneyOrderEntity> journeyOrders;
  final PackageServiceEntity? service;
  final PackageServiceOptionEntity? serviceOption;

  final String? activateTime;

  final List<HistoryEntity>? histories;

  OrderEntity.combo({
    required this.id,
    required this.orderCode,
    required this.title,
    required this.status,
    this.statusRaw,
    required this.orderDate,
    required this.isPayment,
    required this.isCashPayment,
    required this.total,
    this.deposit,
    this.technicianAmount,
    List<String>? technicianIds,
    this.address,
    this.client,
    this.voucher,
    this.cancelReason,
    this.luckyNumbers,
    required this.combo,
    required this.comboPackage,
    this.comboPackages,
    this.comboVariant,
    this.comboStatusRaw,
    this.usageTimeMinutes,
    this.numberUsage,
    this.numberUsageRemaining,
    this.giveMore,
    this.expireDate,
    this.payment,
    this.journeyOrders = const [],
    this.service,
    this.serviceOption,
    this.activateTime,
    this.histories,
  })  : type = CartType.combo,
        services = null,
        technicianIds = technicianIds ?? const [];

  OrderEntity.comboV1({
    required this.id,
    required this.orderCode,
    required this.title,
    required this.status,
    this.statusRaw,
    required this.orderDate,
    required this.isPayment,
    required this.isCashPayment,
    required this.total,
    this.deposit,
    this.technicianAmount,
    List<String>? technicianIds,
    this.address,
    this.client,
    this.voucher,
    this.cancelReason,
    this.luckyNumbers,
    required this.combo,
    this.comboPackage,
    this.comboPackages,
    this.comboStatusRaw,
    this.usageTimeMinutes,
    this.numberUsage,
    this.numberUsageRemaining,
    this.giveMore,
    this.expireDate,
    this.payment,
    this.journeyOrders = const [],
  })  : type = CartType.combo,
        comboVariant = OrderComboVariant.v1_legacy,
        technicianIds = technicianIds ?? const [],
        services = null,
        service = null,
        serviceOption = null,
        activateTime = null,
        // V1 không có histories
        histories = null;

  OrderEntity.comboV2({
    required this.id,
    required this.orderCode,
    required this.title,
    required this.status,
    this.statusRaw,
    required this.orderDate,
    required this.isPayment,
    required this.isCashPayment,
    required this.total,
    this.deposit,
    this.technicianAmount,
    List<String>? technicianIds,
    this.address,
    this.client,
    this.voucher,
    this.cancelReason,
    this.luckyNumbers,
    required this.combo,
    this.comboPackage,
    this.comboPackages,
    this.comboStatusRaw,
    this.usageTimeMinutes,
    this.numberUsage,
    this.numberUsageRemaining,
    this.giveMore,
    this.expireDate,
    this.payment,
    this.journeyOrders = const [],
    this.service,
    this.serviceOption,
    this.activateTime,
    // Thêm vào constructor V2
    this.histories,
  })  : type = CartType.combo,
        comboVariant = OrderComboVariant.v2_flat,
        technicianIds = technicianIds ?? const [],
        services = null;

  OrderEntity.package({
    required this.id,
    required this.orderCode,
    required this.title,
    required this.status,
    this.statusRaw,
    required this.orderDate,
    required this.isPayment,
    required this.isCashPayment,
    required this.total,
    this.deposit,
    this.technicianAmount,
    List<String>? technicianIds,
    this.address,
    this.client,
    this.voucher,
    this.cancelReason,
    this.luckyNumbers,
    required this.services,
    this.payment,
    this.journeyOrders = const [],
  })  : type = CartType.package,
        combo = null,
        comboPackage = null,
        comboPackages = null,
        comboVariant = null,
        comboStatusRaw = null,
        usageTimeMinutes = null,
        numberUsage = null,
        numberUsageRemaining = null,
        giveMore = null,
        expireDate = null,
        service = null,
        serviceOption = null,
        technicianIds = technicianIds ?? const [],
        activateTime = null,
        // Package thường không có histories dạng này
        histories = null;
}

String _pad2(int n) => n.toString().padLeft(2, '0');

String _hhmmFromHM(int h, int m) {
  if (h < 0 || m < 0) return '00:00';
  return '${_pad2(h)}:${_pad2(m % 60)}';
}

String _toHHmmFromMinutes(int minutes) {
  if (minutes <= 0) return '00:00';
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return _hhmmFromHM(h, m);
}

bool _isHHmmLike(String s) =>
    RegExp(r'^\d{1,2}\s*:\s*\d{2}$').hasMatch(s.trim());

int? _minutesFromAny(dynamic v) {
  if (v == null) return null;

  if (v is int) return v >= 0 ? v : null;
  if (v is num) return v >= 0 ? v.round() : null;
  if (v is DateTime) return v.hour * 60 + v.minute;

  final s0 = v.toString().trim();
  if (s0.isEmpty) return null;

  final dt = DateTime.tryParse(s0);
  if (dt != null) return dt.hour * 60 + dt.minute;

  if (_isHHmmLike(s0)) {
    final parts = s0.split(':').map((e) => e.trim()).toList();
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h != null && m != null) return h * 60 + m;
  }
  final dashNorm = s0.replaceAll(RegExp(r'[\u2012\u2013\u2014\u2015\-]+'), ':');
  final mm = RegExp(r'^\s*(\d{1,2})\s*:\s*(\d{1,2})\s*$').firstMatch(dashNorm);
  if (mm != null) {
    final h = int.tryParse(mm.group(1)!);
    final m = int.tryParse(mm.group(2)!);
    if (h != null && m != null && h <= 23 && m <= 59) {
      return h * 60 + m;
    }
  }

  final hmin = RegExp(r'(\d{1,2})\s*(?:h|giờ)\s*(\d{1,2})?').firstMatch(s0);
  if (hmin != null) {
    final h = int.tryParse(hmin.group(1)!);
    final m = int.tryParse(hmin.group(2) ?? '0') ?? 0;
    if (h != null) return h * 60 + m;
  }
  final onlyMin =
      RegExp(r'(\d{1,4})\s*(?:p|phút)\b', caseSensitive: false).firstMatch(s0);
  if (onlyMin != null) {
    final m = int.tryParse(onlyMin.group(1)!);
    if (m != null) return m;
  }

  final firstNum = RegExp(r'\d+').firstMatch(s0);
  if (firstNum != null) {
    final n = int.tryParse(firstNum.group(0)!);
    if (n != null) return n;
  }

  return null;
}

String _ensureHHmm(dynamic raw) {
  final s = (raw?.toString() ?? '').trim();

  if (_isHHmmLike(s)) {
    final parts = s.split(':').map((e) => e.trim()).toList();
    final h = int.tryParse(parts[0]) ?? 0;
    final m = int.tryParse(parts[1]) ?? 0;
    return _hhmmFromHM(h, m);
  }

  final minutes = _minutesFromAny(raw);
  return _toHHmmFromMinutes(minutes ?? 0);
}

dynamic _extractRawServeTime(OrderEntity e) {
  try {
    final services = e.services;
    if (services == null || services.isEmpty) return null;

    final first = services.first;
    final types = (first as dynamic).serviceTypes;

    if (types is! List || types.isEmpty) return null;

    final t0 = types.first;

    final rawDirect = (t0.serveTime ?? t0.time);
    if (rawDirect != null) return rawDirect;

    final rawMinutes = (t0.duration ?? t0.minutes ?? t0.minute);
    if (rawMinutes != null) return rawMinutes;

    final ots = (t0.orderTechnicians as dynamic);
    if (ots is List && ots.isNotEmpty) {
      final ot0 = ots.first;
      final rawOt = (ot0.serveTime ?? ot0.time ?? ot0.schedule);
      if (rawOt != null) return rawOt;
    }
  } catch (err, st) {
    LogUtils.e('Extract serveTime error: $err\n$st');
  }
  return null;
}

extension OrderToTechnician on OrderEntity {
  TechnicianOrderEntity toTechnicianOrder() {
    final oid = id;
    final opcode = orderCode;
    final schedule = orderDate;
    final serveTimeRaw = _deriveServeTime(this, schedule);

    if (type == CartType.combo) {
      return TechnicianOrderEntity.combo(
        id: oid,
        orderId: oid,
        orderCode: opcode,
        technicianOrderCode: null,
        transactionCode: null,
        title: title,
        status: status,
        orderDate: orderDate,
        schedule: schedule,
        serveTime: serveTimeRaw,
        isApprovalPayment: false,
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        client: client?.toEntity(),
        address: address,
        technicianAmount: technicianAmount ?? 0,
        serviceAmount: total,
        combo: combo,
        comboPackage: comboPackage,
      );
    }

    return TechnicianOrderEntity.package(
      id: oid,
      orderId: oid,
      orderCode: opcode,
      technicianOrderCode: null,
      transactionCode: null,
      title: title,
      status: status,
      orderDate: orderDate,
      schedule: schedule,
      serveTime: serveTimeRaw,
      isCashPayment: isCashPayment,
      isApprovalPayment: false,
      isPayment: isPayment,
      address: address,
      client: client?.toEntity(),
      technicianAmount: technicianAmount ?? 0,
      serviceAmount: total,
      services: services,
    );
  }
}

extension OrderComboHelpers on OrderEntity {
  int totalUses() {
    final base = numberUsage ?? 0;
    final bonus = giveMore ?? 0;
    return base + bonus;
  }

  bool canUseCombo() {
    final remain = numberUsageRemaining ?? 0;
    final isActivatedRaw = comboStatusRaw == 'daKichHoat';
    return isActivatedRaw && remain > 0;
  }
}

String _two(int n) => n.toString().padLeft(2, '0');

String _deriveServeTime(OrderEntity e, DateTime? schedule) {
  if (schedule != null) {
    return '${_two(schedule.hour)}:${_two(schedule.minute)}';
  }
  final raw = _extractRawServeTime(e);
  return _ensureHHmm(raw);
}
