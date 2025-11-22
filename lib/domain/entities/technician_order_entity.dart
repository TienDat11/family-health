import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/entities/user_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';

class TechnicianOrderEntity {
  final String id;
  final CartType type;
  final String orderId;
  final String orderCode;
  final String? technicianOrderCode;
  final String? transactionCode;
  final String title;
  final OrderStatus status;
  final DateTime orderDate;
  final DateTime schedule;
  final String serveTime;
  final bool isCashPayment;
  final bool isPayment;
  final bool isApprovalPayment;
  final UserEntity? client;
  final AddressEntity? address;
  final ComboEntity? combo;
  final PackageComboEntity? comboPackage;
  final List<OrderPackageServiceEntity>? services;
  final int technicianAmount;
  final int serviceAmount;
  final int technicianSurchargeByDistance;
  final int technicianSurchargeByTime;

  TechnicianOrderEntity.combo({
    required this.id,
    required this.orderId,
    required this.orderCode,
    this.technicianOrderCode,
    this.transactionCode,
    required this.title,
    required this.status,
    required this.orderDate,
    required this.schedule,
    required this.serveTime,
    required this.isApprovalPayment,
    required this.isPayment,
    required this.isCashPayment,
    this.client,
    this.address,
    this.technicianAmount = 0,
    this.serviceAmount = 0,
    this.technicianSurchargeByDistance = 0,
    this.technicianSurchargeByTime = 0,
    required this.combo,
    required this.comboPackage,
  })  : type = CartType.combo,
        services = null;

  TechnicianOrderEntity.package({
    required this.id,
    required this.orderId,
    required this.orderCode,
    this.technicianOrderCode,
    this.transactionCode,
    required this.title,
    required this.status,
    required this.orderDate,
    required this.schedule,
    required this.serveTime,
    required this.isCashPayment,
    required this.isApprovalPayment,
    required this.isPayment,
    this.address,
    this.client,
    this.technicianAmount = 0,
    this.serviceAmount = 0,
    required this.services,
    this.technicianSurchargeByDistance = 0,
    this.technicianSurchargeByTime = 0,
  })  : type = CartType.package,
        combo = null,
        comboPackage = null;
}
