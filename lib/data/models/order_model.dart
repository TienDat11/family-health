import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:glasses/data/models/address_model.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/combo_package_model.dart';
import 'package:glasses/data/models/order_combo_package_model.dart';
import 'package:glasses/data/models/order_month_combo_model.dart';
import 'package:glasses/data/models/order_package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/models/service_option_model.dart';
import 'package:glasses/data/models/technician_model.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/entities/order_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';
import 'package:glasses/shared/constants/constants.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    @JsonKey(name: '_id') required String id,
    required String code,
    required DateTime date,
    required String? bonusCode,
    required String? dateBonus,
    required int? numberTurnPrize,
    @JsonKey(name: 'clientId') required UserModel? client,
    @JsonKey(name: 'addressId') required AddressModel? address,
    required bool isCashPayment,
    required bool isPayment,
    required String? note,
    required String orderStatus,
    required String typeNewOld,
    required int totalMoney,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(name: 'listOrderMonthCombo')
    required List<OrderMonthComboModel>? orderMonthCombos,
    @JsonKey(name: 'listOrderPackage')
    required List<OrderPackageModel>? orderPackages,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
}

extension OrderModelExtension on OrderModel {
  OrderEntity toListEntity() {
    if (orderMonthCombos != null && orderMonthCombos!.isNotEmpty) {
      final OrderMonthComboModel comboModel = orderMonthCombos!.first;
      final OrderComboPackageModel? comboPackageModel =
          comboModel.orderComboPackages.firstOrNull;

      return OrderEntity.combo(
        id: id,
        orderCode: code,
        title: comboModel.combo.name,
        isCashPayment: isCashPayment,
        status: OrderStatus.ordered,
        orderDate: date,
        address: address?.toEntity(),
        combo: comboModel.combo.toEntity(),
        comboPackage: comboPackageModel?.comboPackage.toEntity(),
      );
    }

    if (orderPackages != null && orderPackages!.isNotEmpty) {
      final OrderPackageModel orderPackageModel = orderPackages!.first;
      return OrderEntity.package(
        id: id,
        orderCode: code,
        title: orderPackageModel.package.name,
        status: OrderStatus.ordered,
        orderDate: date,
        isCashPayment: isCashPayment,
        address: address?.toEntity(),
        services: orderPackageModel.orderServices?.map((e) {
          return OrderPackageServiceEntity(
            id: e.id,
            schedule: e.orderTechnician.schedule,
            serveTime: e.orderTechnician.serveTime,
            service: e.service.toEntity(),
            technician: e.orderTechnician.technician.toListEntity(),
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
    return OrderEntity.package(
      id: id,
      orderCode: Constants.kEmpty,
      title: Constants.kEmpty,
      orderDate: DateTime.now(),
      isCashPayment: false,
      status: OrderStatus.cancelled,
      services: [],
    );
  }
}
