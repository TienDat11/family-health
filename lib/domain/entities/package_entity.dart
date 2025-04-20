class PackageEntity {
  final String id;
  final String name;
  final String startTime;
  final String endTime;
  final String area;
  final String note;
  final bool isActivate;
  final int maxPrice;
  final double averageStar;
  final int numberUsed;
  final List<SurchargeEntity> listSurcharge;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String image;
  final double maxStar;
  final List<ServiceEntity> listService;

  PackageEntity({
    required this.id,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.area,
    required this.note,
    required this.isActivate,
    required this.maxPrice,
    required this.averageStar,
    required this.numberUsed,
    required this.listSurcharge,
    required this.createdAt,
    required this.updatedAt,
    required this.image,
    required this.maxStar,
    required this.listService,
  });
}

class SurchargeEntity {
  final String type;
  final String from;
  final String to;
  final int price;
  final String id;

  SurchargeEntity({
    required this.type,
    required this.from,
    required this.to,
    required this.price,
    required this.id,
  });
}

class ServiceEntity {
  final String id;
  final String name;
  final String packageId;
  final double averageStar;
  final int numberUsed;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String image;
  final double maxStar;
  final List<ServiceTypeEntity> listServiceType;

  ServiceEntity({
    required this.id,
    required this.name,
    required this.packageId,
    required this.averageStar,
    required this.numberUsed,
    required this.createdAt,
    required this.updatedAt,
    required this.image,
    required this.maxStar,
    required this.listServiceType,
  });
}

class ServiceTypeEntity {
  final String id;
  final String name;
  final String serviceId;
  final int price;
  final int discount;
  final int percent;
  final String type;
  final DateTime createdAt;
  final DateTime updatedAt;

  ServiceTypeEntity({
    required this.id,
    required this.name,
    required this.serviceId,
    required this.price,
    required this.discount,
    required this.percent,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });
}
