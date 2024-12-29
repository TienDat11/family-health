import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/combo_package_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';
import 'package:glasses/data/models/order_model.dart';
import 'package:glasses/data/models/order_month_combo_model.dart';
import 'package:glasses/data/models/order_package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/technician_order_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'technician_order_model.freezed.dart';
part 'technician_order_model.g.dart';

@freezed
class TechnicianOrderModel with _$TechnicianOrderModel {
  factory TechnicianOrderModel({
    @JsonKey(name: "_id") required String id,
    @JsonKey(name: "orderId") required OrderModel order,
    required String technicianStatus,
    @JsonKey(name: "schedule") required DateTime schedule,
    @JsonKey(name: "serveTime") required String serveTime,
    @JsonKey(name: "technicianId") required TechnicianModel technician,
  }) = _TechnicianOrderModel;

  factory TechnicianOrderModel.fromJson(Map<String, dynamic> json) =>
      _$TechnicianOrderModelFromJson(json);
}

extension TechnicianOrderModelExtension on TechnicianOrderModel {
  TechnicianOrderEntity toListEntity() {
    if (order.orderMonthCombos != null && order.orderMonthCombos!.isNotEmpty) {
      final OrderMonthComboModel comboModel = order.orderMonthCombos!.first;
      final OrderComboPackageModel? comboPackageModel =
          comboModel.orderComboPackages.firstOrNull;

      return TechnicianOrderEntity.combo(
        id: id,
        orderId: order.id,
        orderCode: order.code,
        title: comboModel.combo.name,
        isCashPayment: order.isCashPayment,
        status: OrderStatus.ordered,
        orderDate: order.date,
        address: order.address?.toEntity(),
        combo: comboModel.combo.toEntity(),
        comboPackage: comboPackageModel?.comboPackage.toEntity(),
      );
    }

    if (order.orderPackages != null && order.orderPackages!.isNotEmpty) {
      final OrderPackageModel orderPackageModel = order.orderPackages!.first;
      return TechnicianOrderEntity.package(
        id: id,
        orderId: order.id,
        orderCode: order.code,
        title: orderPackageModel.package.name ?? Constants.kEmpty,
        status: OrderStatus.fromValue(technicianStatus),
        orderDate: order.date,
        isCashPayment: order.isCashPayment,
        address: order.address?.toEntity(),
        services: orderPackageModel.orderServices?.map((e) {
          return OrderPackageServiceEntity(
            id: e.id,
            schedule: e.orderTechnician.schedule,
            serveTime: e.orderTechnician.serveTime,
            service: e.service.toEntity(),
            technician: technician.toListEntity(),
            serviceType: e.listOrderServiceType.map((e) {
              return OrderServiceTypeEntity(
                id: e.id,
                serviceOption: e.serviceType.toEntity(),
                quantity: e.quantity,
              );
            }).first,
          );
        }).toList(),
      );
    }

    // error order
    return TechnicianOrderEntity.package(
      id: Constants.kEmpty,
      orderId: Constants.kEmpty,
      orderCode: Constants.kEmpty,
      title: Constants.kEmpty,
      orderDate: DateTime.now(),
      isCashPayment: false,
      status: OrderStatus.cancelled,
      services: [],
    );
  }
}
