import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/combo_package_model.dart';
import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/data/models/order_cancel_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';
import 'package:glasses/data/models/order_month_combo_model.dart';
import 'package:glasses/data/models/order_package_model.dart';
import 'package:glasses/data/models/order_technician_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'code') required String code,
    required DateTime? date,
    required String? bonusCode,
    required String? dateBonus,
    required int? numberTurnPrize,
    @JsonKey(name: 'clientId') required UserModelOrId? client,
    @JsonKey(name: 'addressId') AddressModelOrId? address,
    @JsonKey(name: 'technicianIds') List<String>? technicians,
    required bool isCashPayment,
    required bool isPayment,
    required bool? isApprovalPayment,
    required String? note,
    required String? orderStatus,
    required String? typeNewOld,
    required int totalMoney,
    required int? depositMoney,
    required int technicianAmount,
    required DateTime? createdAt,
    required DateTime? updatedAt,
    @JsonKey(name: 'listOrderMonthCombo')
    List<OrderMonthComboModel>? orderMonthCombos,
    @JsonKey(name: 'luckyNumberIds')
    @LuckyModelOrIdListConverter()
    List<ModelOrId<LuckyNumberModel>>? luckyNumbers,
    @JsonKey(name: 'listOrderPackage') List<OrderPackageModel>? orderPackages,
    @JsonKey(name: 'clientCancelOrderId') OrderCancelModel? orderCancel,
    @JsonKey(name: 'monthComboId') ComboModel? monthCombo,
    @JsonKey(name: 'listOrderComboPackage')
    List<OrderComboPackageModel>? orderComboPackages,
    DateTime? expireDate,
    int? numberUsage,
    int? giveMore,
    int? numberUsageRemaining,
    int? usageTime,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}

extension OrderModelExtension on OrderModel {
  List<String> _collectTechIdsFallback() {
    final set = <String>{};
    for (final p in orderPackages ?? const []) {
      for (final s in p.orderServices ?? const []) {
        for (final t in s.listOrderServiceType) {
          for (final ot in t.orderTechnicians ?? const []) {
            final tid = ot.technician?.id ?? ot.technicianId ?? '';
            if (tid.isNotEmpty) set.add(tid);
          }
        }
      }
    }
    for (final mc in orderMonthCombos ?? const []) {
      for (final cp in mc.orderComboPackages) {
        for (final s in cp.orderServices ?? const []) {
          for (final t in s.listOrderServiceType) {
            for (final ot in t.orderTechnicians ?? const []) {
              final tid = ot.technician?.id ?? ot.technicianId ?? '';
              if (tid.isNotEmpty) set.add(tid);
            }
          }
        }
      }
    }
    return set.toList();
  }

  List<String> get _techIds => (technicians != null && technicians!.isNotEmpty)
      ? technicians!
      : _collectTechIdsFallback();

  OrderStatus? _tryParseEnum(String? v) {
    if (v == null) return null;
    for (final s in OrderStatus.values) {
      if (s.value == v) return s;
    }
    return null;
  }

  String? _normalizeComboActivationRaw(String? v) {
    if (v == 'daKichHoat') return 'daKichHoat';
    if (v == 'choKichHoat') return 'choKichHoat';
    return null;
  }

  OrderEntity toListEntity() {
    final parsedEnum = _tryParseEnum(orderStatus);
    final rawActivation = _normalizeComboActivationRaw(orderStatus);

    if (orderMonthCombos != null && orderMonthCombos!.isNotEmpty) {
      final OrderMonthComboModel comboModel = orderMonthCombos!.first;
      final OrderComboPackageModel? firstComboPackage =
          comboModel.orderComboPackages.firstOrNull;

      return OrderEntity.comboV1(
        id: id,
        orderCode: code,
        title: comboModel.combo.name,
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        status: parsedEnum ?? OrderStatus.all,
        total: totalMoney,
        deposit: depositMoney,
        technicianAmount: technicianAmount,
        orderDate: date ?? DateTime.now(),
        address: address?.model?.toEntity(),
        luckyNumbers: (luckyNumbers ?? [])
            .map((e) => e.model?.toEntityOrNull())
            .whereType<LuckyNumberEntity>()
            .toList(),
        cancelReason: orderCancel?.reason ?? orderCancel?.description ?? '',
        combo: comboModel.combo.toEntity(),
        comboPackage: firstComboPackage?.comboPackage.toEntity(),
        client: client?.model,
        technicianIds: _techIds,
        comboPackages: comboModel.orderComboPackages
            .map((e) => e.comboPackage.toEntity())
            .toList(),
        usageTimeMinutes: comboModel.combo.usageTime,
        comboStatusRaw: rawActivation,
        statusRaw: parsedEnum == null ? rawActivation : null,
      );
    }

    final bool hasV2Signals = monthCombo != null ||
        expireDate != null ||
        numberUsage != null ||
        giveMore != null ||
        numberUsageRemaining != null ||
        usageTime != null ||
        (orderComboPackages != null && orderComboPackages!.isNotEmpty);

    if (hasV2Signals) {
      return OrderEntity.comboV2(
        id: id,
        orderCode: code,
        title: monthCombo?.name ?? Constants.kEmpty,
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        status: parsedEnum ?? OrderStatus.all,
        total: totalMoney,
        deposit: depositMoney,
        technicianAmount: technicianAmount,
        orderDate: date ?? DateTime.now(),
        address: address?.model?.toEntity(),
        luckyNumbers: (luckyNumbers ?? [])
            .map((e) => e.model?.toEntityOrNull())
            .whereType<LuckyNumberEntity>()
            .toList(),
        cancelReason: orderCancel?.reason ?? orderCancel?.description ?? '',
        combo: monthCombo?.toEntity(),
        comboPackage: (orderComboPackages?.isNotEmpty ?? false)
            ? orderComboPackages!.first.comboPackage.toEntity()
            : null,
        comboPackages: (orderComboPackages ?? [])
            .map((e) => e.comboPackage.toEntity())
            .toList(),
        client: client?.model,
        technicianIds: _techIds,
        expireDate: expireDate,
        numberUsage: numberUsage,
        giveMore: giveMore,
        numberUsageRemaining: numberUsageRemaining,
        usageTimeMinutes: usageTime,
        comboStatusRaw: rawActivation,
        statusRaw: parsedEnum == null ? rawActivation : null,
      );
    }

    if (orderPackages != null && orderPackages!.isNotEmpty) {
      final OrderPackageModel orderPackageModel = orderPackages!.first;
      final parsedPkg = _tryParseEnum(orderStatus);

      return OrderEntity.package(
        id: id,
        orderCode: code,
        title: orderPackageModel.package?.name ?? Constants.kEmpty,
        status: parsedPkg ?? OrderStatus.all,
        orderDate: date ?? DateTime.now(),
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        total: totalMoney,
        deposit: depositMoney,
        technicianAmount: technicianAmount,
        address: address?.model?.toEntity(),
        luckyNumbers: (luckyNumbers ?? [])
            .map((e) => e.model?.toEntityOrNull())
            .whereType<LuckyNumberEntity>()
            .toList(),
        cancelReason: orderCancel?.reason ?? orderCancel?.description ?? '',
        voucher: orderPackageModel.voucher?.toListEntity(),
        services: orderPackageModel.orderServices?.map((e) {
          return OrderPackageServiceEntity(
            id: e.id,
            service: e.service?.toEntity(),
            serviceTypes: e.listOrderServiceType.map((e) {
              return OrderServiceTypeEntity(
                id: e.id,
                serviceOption: e.serviceType?.toEntity(),
                quantity: e.quantity,
                schedule: (e.orderTechnicians ?? []).isNotEmpty
                    ? e.orderTechnicians!.first.schedule
                    : null,
                serveTime: (e.orderTechnicians ?? []).isNotEmpty
                    ? e.orderTechnicians!.first.serveTime
                    : null,
                orderTechnicians: (e.orderTechnicians ?? [])
                    .map((t) => t.toEntity())
                    .toList(),
                estimateTime: (e.orderTechnicians ?? []).isNotEmpty
                    ? e.orderTechnicians!.first.estimateTime
                    : null,
              );
            }).toList(),
          );
        }).toList(),
        client: client?.model,
        technicianIds: _techIds,
        statusRaw: parsedPkg == null ? orderStatus : null,
      );
    }

    final parsedFallback = _tryParseEnum(orderStatus);

    return OrderEntity.package(
      id: id,
      orderCode: Constants.kEmpty,
      client: client?.model,
      title: Constants.kEmpty,
      total: 0,
      technicianAmount: 0,
      orderDate: DateTime.now(),
      isCashPayment: false,
      isPayment: false,
      status: parsedFallback ?? OrderStatus.all,
      services: const [],
      cancelReason: '',
      technicianIds: _techIds,
      statusRaw: parsedFallback == null ? orderStatus : null,
    );
  }
}
