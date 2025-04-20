import 'package:glasses/domain/entities/order_technician_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';

class OrderPackageServiceEntity {
  final String id;
  final PackageServiceEntity? service;
  final List<OrderServiceTypeEntity> serviceTypes;

  OrderPackageServiceEntity({
    required this.id,
    required this.serviceTypes,
    this.service,
  });
}

class OrderServiceTypeEntity {
  final String id;
  final PackageServiceOptionEntity? serviceOption;
  final int quantity;
  final DateTime? schedule;
  final String? serveTime;
  final List<OrderTechnicianEntity> orderTechnicians;

  OrderServiceTypeEntity({
    required this.id,
    required this.serviceOption,
    required this.quantity,
    this.schedule,
    this.serveTime,
    this.orderTechnicians = const [],
  });
}
