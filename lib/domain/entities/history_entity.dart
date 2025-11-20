import 'package:glasses/domain/entities/order_technician_entity.dart';

class HistoryEntity {
  final String id;
  final String packageName;
  final String packageImage;
  final String formattedUsage;
  final int usageNumber;
  final List<HistoryServiceEntity> services;

  HistoryEntity({
    required this.id,
    required this.packageName,
    required this.packageImage,
    required this.formattedUsage,
    required this.usageNumber,
    required this.services,
  });
}

class HistoryServiceEntity {
  final String id;
  final String name;
  final String image;
  final List<HistoryServiceTypeEntity> listServiceType;

  HistoryServiceEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.listServiceType,
  });
}

class HistoryServiceTypeEntity {
  final String id;
  final String name;
  final int quantity;
  final List<OrderTechnicianEntity> technicians;

  HistoryServiceTypeEntity({
    required this.id,
    required this.name,
    required this.quantity,
    required this.technicians,
  });
}
