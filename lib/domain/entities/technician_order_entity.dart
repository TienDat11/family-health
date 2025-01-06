import 'package:glasses/domain/entities/address_entity.dart';
import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';
import 'package:glasses/domain/entities/order_package_service_entity.dart';
import 'package:glasses/domain/enums/order_status.dart';

class TechnicianOrderEntity {
  final String id;
  final CartType type;
  final String orderId;
  final String orderCode;
  final String title;
  final OrderStatus status;
  final DateTime orderDate;
  final DateTime schedule;
  final String serveTime;
  final bool isCashPayment;
  final AddressEntity? address;
  final ComboEntity? combo;
  final PackageComboEntity? comboPackage;
  final List<OrderPackageServiceEntity>? services;

  TechnicianOrderEntity.combo({
    required this.id,
    required this.orderId,
    required this.orderCode,
    required this.title,
    required this.status,
    required this.orderDate,
    required this.schedule,
    required this.serveTime,
    required this.isCashPayment,
    this.address,
    required this.combo,
    required this.comboPackage,
  })  : type = CartType.combo,
        services = null;

  TechnicianOrderEntity.package({
    required this.id,
    required this.orderId,
    required this.orderCode,
    required this.title,
    required this.status,
    required this.orderDate,
    required this.schedule,
    required this.serveTime,
    required this.isCashPayment,
    this.address,
    required this.services,
  })  : type = CartType.package,
        combo = null,
        comboPackage = null;
}
