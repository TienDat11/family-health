import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/combo_package_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/order_month_combo_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/technician_order_package_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'technician_order_model.freezed.dart';
part 'technician_order_model.g.dart';

@freezed
class TechnicianOrderModel with _$TechnicianOrderModel {
  factory TechnicianOrderModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "code") required String? technicianOrderCode,
    @JsonKey(name: "transactionCode") required String? transactionCode,
    @JsonKey(name: "orderServiceTypeId") required String? orderServiceTypeId,
    @JsonKey(name: "orderId") required OrderModel order,
    @JsonKey(name: "technicianStatus") required String technicianStatus,
    @JsonKey(name: "technicianAmount") int? technicianAmount,
    @JsonKey(name: "technicianSurchargeByTime") int? technicianSurchargeByTime,
    @JsonKey(name: "technicianSurchargeByDistance")
    int? technicianSurchargeByDistance,
    @JsonKey(name: "serviceAmount") int? serviceAmount,
    @JsonKey(name: "schedule") required DateTime schedule,
    @JsonKey(name: "serveTime") required String serveTime,
    @JsonKey(name: "technicianId") required TechnicianModel technician,
    @JsonKey(name: "isCashPayment") required bool? isCashPayment,
    @JsonKey(name: "isPayment") required bool? isPayment,
    @JsonKey(name: "isApprovalPayment") required bool? isApprovalPayment,
    @JsonKey(name: "orderPackageId")
    required TechnicianOrderPackageModel? orderPackage,
  }) = _TechnicianOrderModel;

  factory TechnicianOrderModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianOrderModelFromJson(json);
}

extension TechnicianOrderModelExtension on TechnicianOrderModel {
  TechnicianOrderEntity toListEntity() {
    if (order.orderMonthCombos != null && order.orderMonthCombos!.isNotEmpty) {
      final OrderMonthComboModel comboModel = order.orderMonthCombos!.first;
      final OrderComboPackageModel? comboPackageModel =
          comboModel.orderComboPackages.isNotEmpty
              ? comboModel.orderComboPackages.first
              : null;

      return TechnicianOrderEntity.combo(
        id: id,
        orderId: order.id,
        orderCode: order.code,
        technicianOrderCode: technicianOrderCode,
        transactionCode: transactionCode,
        title: comboModel.combo.name,
        isCashPayment: isCashPayment ?? false,
        isPayment: isPayment ?? false,
        isApprovalPayment: isApprovalPayment ?? false,
        status: OrderStatus.ordered,
        orderDate: DateTime.tryParse(order.date ?? '') ?? DateTime.now(),
        schedule: schedule,
        serveTime: serveTime,
        technicianAmount: technicianAmount ?? 0,
        serviceAmount: (order.totalMoney ?? 0) - (order.depositMoney ?? 0),
        client: (order.client?.model != null)
            ? order.client?.model!.toEntity()
            : null,
        address: order.address?.model?.toEntity(),
        combo: comboModel.combo.toEntity(),
        comboPackage: comboPackageModel?.comboPackage.toEntity(),
        technicianSurchargeByTime: technicianSurchargeByTime ?? 0,
        technicianSurchargeByDistance: technicianSurchargeByDistance ?? 0,
      );
    }

    if (orderPackage != null) {
      return TechnicianOrderEntity.package(
        id: id,
        orderId: order.id,
        orderCode: order.code,
        technicianOrderCode: technicianOrderCode,
        transactionCode: transactionCode,
        title: orderPackage?.package?.name ?? Constants.kEmpty,
        status: OrderStatus.fromValue(technicianStatus),
        orderDate: DateTime.tryParse(order.date ?? '') ?? DateTime.now(),
        schedule: schedule,
        serveTime: serveTime,
        isCashPayment: isCashPayment ?? false,
        isPayment: isPayment ?? false,
        isApprovalPayment: isApprovalPayment ?? false,
        technicianAmount: technicianAmount ?? 0,
        serviceAmount: (order.totalMoney ?? 0) - (order.depositMoney ?? 0),
        client: (order.client?.model != null)
            ? order.client?.model!.toEntity()
            : null,
        address: order.address?.model?.toEntity(),
        technicianSurchargeByTime: technicianSurchargeByTime ?? 0,
        technicianSurchargeByDistance: technicianSurchargeByDistance ?? 0,
        services: orderPackage?.orderServices?.map((e) {
          return OrderPackageServiceEntity(
            id: e.id,
            service: e.service?.toEntity(),
            serviceTypes: e.listOrderServiceType
                .map((e) {
                  return OrderServiceTypeEntity(
                    id: e.id,
                    serviceOption: e.serviceType?.toEntity(),
                    quantity: e.quantity,
                    schedule: schedule,
                    serveTime: serveTime,
                    orderTechnicians: [
                      OrderTechnicianEntity(
                        id: id,
                        technician: technician.toListEntity(),
                      )
                    ],
                  );
                })
                .where((e) => e.id == orderServiceTypeId)
                .toList(),
          );
        }).toList(),
      );
    }

    return TechnicianOrderEntity.package(
      id: Constants.kEmpty,
      orderId: Constants.kEmpty,
      orderCode: Constants.kEmpty,
      technicianOrderCode: Constants.kEmpty,
      transactionCode: Constants.kEmpty,
      title: Constants.kEmpty,
      orderDate: DateTime.now(),
      schedule: DateTime.now(),
      serveTime: "",
      isCashPayment: false,
      isPayment: false,
      isApprovalPayment: false,
      status: OrderStatus.cancelled,
      services: [],
      technicianSurchargeByTime: 0,
      technicianSurchargeByDistance: 0,
    );
  }
}

typedef JsonMap = Map<String, dynamic>;

List<dynamic> _extractItemsList(JsonMap root) {
  for (final key in const ['content', 'items', 'data', 'results']) {
    final v = root[key];
    if (v is List) return v;
  }
  if (root['list'] is List) return root['list'] as List;
  return const [];
}

dynamic sanitizeTechnicianOrdersPayload(dynamic payload) {
  if (payload is List) {
    final cleaned = payload.where((e) {
      if (e is! JsonMap) return false;
      final order = e['orderId'];
      return order is JsonMap;
    }).toList();
    return cleaned;
  }

  if (payload is JsonMap) {
    final items = _extractItemsList(payload);
    if (items.isEmpty) return payload;

    final cleaned = items.where((e) {
      if (e is! JsonMap) return false;
      final order = e['orderId'];
      return order is JsonMap;
    }).toList();

    for (final key in const ['content', 'items', 'data', 'results', 'list']) {
      if (payload[key] is List) {
        payload = Map<String, dynamic>.from(payload)..[key] = cleaned;
        break;
      }
    }
    return payload;
  }

  return payload;
}

TechnicianOrderModel? tryParseTechnicianOrderModel(dynamic json) {
  if (json is! JsonMap) return null;
  final order = json['orderId'];
  if (order is! JsonMap) return null;
  try {
    return TechnicianOrderModel.fromJson(json);
  } catch (_) {
    return null;
  }
}
