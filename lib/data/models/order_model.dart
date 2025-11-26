import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/combo_package_model.dart';
import 'package:glasses/data/models/history_model.dart';
import 'package:glasses/data/models/journey_order_model.dart';
import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/data/models/order_cancel_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';
import 'package:glasses/data/models/order_month_combo_model.dart';
import 'package:glasses/data/models/order_package_model.dart';
import 'package:glasses/data/models/order_service_model.dart';
import 'package:glasses/data/models/order_technician_model.dart';
import 'package:glasses/data/models/package_model_converter.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/models/voucher_model.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/history_entity.dart'; // Import file mới
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/order_payment_entity.dart';
import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/domain/enums/payment_method.dart';
import 'package:glasses/shared/constants/constants.dart';
import 'package:glasses/shared/utils/datetime_utils.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class OrderDetailInfoModel with _$OrderDetailInfoModel {
  const factory OrderDetailInfoModel({
    @JsonKey(name: 'activateTime') String? activateTime,
    @JsonKey(name: 'orderSuccessTime') String? orderSuccessTime,
  }) = _OrderDetailInfoModel;

  factory OrderDetailInfoModel.fromJson(Map<String, dynamic> json) =>
      _$OrderDetailInfoModelFromJson(json);
}

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: '_id') required String id,
    @JsonKey(name: 'code') required String code,
    String? date,
    String? bonusCode,
    String? dateBonus,
    int? numberTurnPrize,
    @JsonKey(name: 'clientId') UserModelOrId? client,
    @JsonKey(name: 'addressId') AddressModelOrId? address,
    @JsonKey(name: 'technicianIds') List<String>? technicians,
    required bool isCashPayment,
    required bool isPayment,
    bool? isApprovalPayment,
    String? note,
    String? orderStatus,
    String? typeNewOld,
    int? totalMoney,
    int? depositMoney,
    num? technicianAmount,
    String? createdAt,
    String? updatedAt,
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
    @JsonKey(name: 'listJourneyOrder')
    List<JourneyOrderModel>? listJourneyOrder,
    String? expireDate,
    int? numberUsage,
    int? giveMore,
    int? numberUsageRemaining,
    int? usageTime,
    String? clientPhone,
    @JsonKey(name: 'serviceId') ServiceModel? service,
    @JsonKey(name: 'serviceTypeId') ServiceOptionModel? serviceType,
    int? servicePrice,
    bool? userConfirmPayment,
    String? paymentContent,
    int? promotionAmount,
    int? countService,
    String? typeOrder,
    List<String>? listItemSearch,
    OrderDetailInfoModel? detail,
    @JsonKey(name: 'histories') List<HistoryModel>? histories,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}

extension OrderModelExtension on OrderModel {
  List<String> _collectTechIdsFallback() {
    final set = <String>{};
    for (final p in orderPackages ?? const []) {
      _collectTechsFromPackage(p, set);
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

  void _collectTechsFromPackage(OrderPackageModel p, Set<String> set) {
    for (final s in p.orderServices ?? const []) {
      for (final t in s.listOrderServiceType) {
        for (final ot in t.orderTechnicians ?? const []) {
          final tid = ot.technician?.id ?? ot.technicianId ?? '';
          if (tid.isNotEmpty) set.add(tid);
        }
      }
    }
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
    if (v == 'tuChoiKichHoat') return 'tuChoiKichHoat';
    return null;
  }

  List<OrderPackageServiceEntity> _mapServices(
      List<OrderServiceModel>? services) {
    return (services ?? []).map((e) {
      return OrderPackageServiceEntity(
        id: e.id,
        service: e.service?.toEntity(),
        serviceTypes: e.listOrderServiceType.map((e) {
          return OrderServiceTypeEntity(
            id: e.id,
            serviceOption: e.serviceType?.toEntity(),
            quantity: e.quantity,
            schedule: (e.orderTechnicians ?? []).isNotEmpty
                ? DateTime.tryParse(
                    e.orderTechnicians!.first.schedule?.toString() ?? '')
                : null,
            serveTime: (e.orderTechnicians ?? []).isNotEmpty
                ? e.orderTechnicians!.first.serveTime
                : null,
            orderTechnicians:
                (e.orderTechnicians ?? []).map((t) => t.toEntity()).toList(),
            estimateTime: (e.orderTechnicians ?? []).isNotEmpty
                ? e.orderTechnicians!.first.estimateTime
                : null,
          );
        }).toList(),
      );
    }).toList();
  }

  HistoryEntity _mapToHistoryEntity(HistoryModel model) {
    final DateTime start = model.date ?? DateTime.now();

    String? durationName;
    try {
      durationName = model.listOrderService?.firstOrNull?.listOrderServiceType
          .firstOrNull?.serviceType?.name;
    } catch (_) {}

    final String usageString =
        DatetimeUtils.formatHistoryUsage(start, durationName);

    return HistoryEntity(
      id: model.id,
      packageName: model.packageInfo?.name ?? Constants.kEmpty,
      packageImage: model.packageInfo?.image ?? '',
      formattedUsage: usageString,
      usageNumber: model.usageNumber ?? 0,
      services: (model.listOrderService ?? []).map((os) {
        return HistoryServiceEntity(
          id: os.id,
          name: os.service?.name ?? Constants.kEmpty,
          image: os.service?.image ?? '',
          listServiceType: os.listOrderServiceType.map((ost) {
            return HistoryServiceTypeEntity(
              id: ost.id,
              name: ost.serviceType?.name ?? Constants.kEmpty,
              quantity: ost.quantity,
              // 2. Map danh sách kỹ thuật viên (nested object)
              technicians: (ost.orderTechnicians ?? [])
                  .map((ot) => ot.toEntity())
                  .toList(),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  OrderEntity toListEntity() {
    final parsedEnum = _tryParseEnum(orderStatus);
    final rawActivation = _normalizeComboActivationRaw(orderStatus);
    final OrderPaymentEntity pay = _buildPaymentEntity();

    if (orderMonthCombos != null && orderMonthCombos!.isNotEmpty) {
      final OrderMonthComboModel comboModel = orderMonthCombos!.first;
      final OrderComboPackageModel? firstComboPackage =
          comboModel.orderComboPackages.isNotEmpty
              ? comboModel.orderComboPackages.first
              : null;

      return OrderEntity.comboV1(
        id: id,
        orderCode: code,
        title: comboModel.combo.name,
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        status: parsedEnum ?? OrderStatus.all,
        total: totalMoney ?? 0,
        deposit: depositMoney,
        technicianAmount: ((technicianAmount ?? 0) as num).toInt(),
        orderDate: DateTime.tryParse(date ?? '') ?? DateTime.now(),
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
        payment: pay,
        journeyOrders: (listJourneyOrder ?? const [])
            .map((j) =>
                JourneyOrderEntity(id: j.id, status: j.status, date: j.date))
            .toList(),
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
      final title = monthCombo?.name ??
          (service?.name.isNotEmpty ?? false
              ? '${service!.name} - ${serviceType?.name ?? ''}'
              : Constants.kEmpty);

      return OrderEntity.comboV2(
        id: id,
        orderCode: code,
        title: title,
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        status: parsedEnum ?? OrderStatus.all,
        total: totalMoney ?? 0,
        deposit: depositMoney,
        technicianAmount: ((technicianAmount ?? 0) as num).toInt(),
        orderDate: DateTime.tryParse(date ?? '') ?? DateTime.now(),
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
        expireDate: DateTime.tryParse(expireDate ?? ''),
        numberUsage: numberUsage,
        giveMore: giveMore,
        numberUsageRemaining: numberUsageRemaining,
        usageTimeMinutes: usageTime,
        comboStatusRaw: rawActivation,
        statusRaw: parsedEnum == null ? rawActivation : null,
        payment: pay,
        journeyOrders: (listJourneyOrder ?? const [])
            .map((j) =>
                JourneyOrderEntity(id: j.id, status: j.status, date: j.date))
            .toList(),
        service: service?.toEntity(),
        serviceOption: serviceType?.toEntity(),
        activateTime: detail?.activateTime,
        histories: histories?.map((e) => _mapToHistoryEntity(e)).toList(),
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
        orderDate: DateTime.tryParse(date ?? '') ?? DateTime.now(),
        isPayment: isPayment,
        isCashPayment: isCashPayment,
        total: totalMoney ?? 0,
        deposit: depositMoney,
        technicianAmount: ((technicianAmount ?? 0) as num).toInt(),
        address: address?.model?.toEntity(),
        luckyNumbers: (luckyNumbers ?? [])
            .map((e) => e.model?.toEntityOrNull())
            .whereType<LuckyNumberEntity>()
            .toList(),
        cancelReason: orderCancel?.reason ?? orderCancel?.description ?? '',
        voucher: orderPackageModel.voucher?.toListEntity(),
        services: _mapServices(orderPackageModel.orderServices),
        journeyOrders: (listJourneyOrder ?? const [])
            .map((j) =>
                JourneyOrderEntity(id: j.id, status: j.status, date: j.date))
            .toList(),
        client: client?.model,
        technicianIds: _techIds,
        statusRaw: parsedPkg == null ? orderStatus : null,
        payment: pay,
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
      payment: pay,
      journeyOrders: (listJourneyOrder ?? const [])
          .map((j) =>
              JourneyOrderEntity(id: j.id, status: j.status, date: j.date))
          .toList(),
    );
  }

  OrderPaymentEntity _buildPaymentEntity() {
    int base = 0;
    int itemDiscount = 0;
    String? voucherCode;

    if ((orderPackages ?? []).isNotEmpty) {
      final firstPkg = orderPackages!.first;
      voucherCode = firstPkg.voucher?.code;
      for (final s in firstPkg.orderServices ?? const []) {
        for (final t in s.listOrderServiceType) {
          final dynamic _priceRaw = t.serviceType?.price ?? 0;
          final dynamic _percentRaw = t.serviceType?.discount ?? 0;
          final dynamic _qtyRaw = t.quantity;
          final int price =
              _priceRaw is int ? _priceRaw : (_priceRaw as num).toInt();
          final int percent =
              _percentRaw is int ? _percentRaw : (_percentRaw as num).toInt();
          final int qty = _qtyRaw is int ? _qtyRaw : (_qtyRaw as num).toInt();
          base += price * qty;
          itemDiscount += ((price * percent) ~/ 100) * qty;
        }
      }
    }

    if (base == 0 && serviceType != null) {
      base = serviceType!.price ?? 0;
      itemDiscount = serviceType!.discount ?? 0;
    }

    if (base == 0) {
      base = totalMoney ?? 0;
    }

    final int promotion = promotionAmount ?? 0;

    final int surchargeTotal =
        (((totalMoney ?? 0) - (base - itemDiscount - promotion))
                .clamp(0, totalMoney ?? 0))
            .toInt();

    final List<OrderSurchargeItemEntity> sur = surchargeTotal > 0
        ? [
            OrderSurchargeItemEntity(
              code: 'surchargeTotal',
              label: 'Phụ thu',
              amount: surchargeTotal,
            )
          ]
        : const [];

    return OrderPaymentEntity(
      subtotal: base,
      discount: itemDiscount + promotion,
      voucherCode: voucherCode,
      surcharges: sur,
      shippingFee: null,
      onSiteFee: null,
      total: totalMoney ?? 0,
      paymentMethod: isCashPayment ? PaymentMethod.cash : null,
      transactionId: null,
      isCashPayment: isCashPayment,
      isPayment: isPayment,
    );
  }
}
