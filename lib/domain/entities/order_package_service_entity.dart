import 'package:glasses/domain/entities/service_entity.dart';
import 'package:glasses/domain/entities/technician_entity.dart';

class OrderPackageServiceEntity {
  final String id;
  final DateTime schedule;
  final String serveTime;

  final PackageServiceEntity service;
  final TechnicianEntity technician;
  final OrderServiceTypeEntity serviceType;

  OrderPackageServiceEntity({
    required this.id,
    required this.schedule,
    required this.serveTime,
    required this.service,
    required this.technician,
    required this.serviceType,
  });
}

class OrderServiceTypeEntity {
  final String id;
  final PackageServiceOptionEntity serviceOption;
  final int quantity;

  OrderServiceTypeEntity({
    required this.id,
    required this.serviceOption,
    required this.quantity,
  });
}
