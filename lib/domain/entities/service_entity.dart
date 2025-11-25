import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/voucher_entity.dart';

class PackageServiceOptionEntity extends CartItemOptionEntity {
  final int percent;

  PackageServiceOptionEntity({
    required super.id,
    String? serviceId,
    required super.title,
    required super.price,
    required super.discount,
    this.percent = 0,
  }) : super(serviceId: serviceId);
}

class PackageServiceEntity extends CartItemEntity {
  List<PackageServiceOptionEntity> options;
  final String? packageId;
  final double? averageStar;
  final int? numberUsed;
  final bool? isActivate;
  PackageServiceEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    this.options = const [],
    this.packageId,
    this.averageStar = 0,
    this.numberUsed = 0,
    this.isActivate = false,
  });
}

class ServiceEntity extends CartEntity {
  final String description;
  final int numOfUsed;
  final double rating;
  final int countRating;
  final String price;
  final List<PackageServiceEntity> packages;
  final List<RatingEntity>? listRatings;
  final List<VoucherEntity>? listVouchers;

  ServiceEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    required this.description,
    required this.price,
    required this.numOfUsed,
    required this.rating,
    this.countRating = 0,
    this.packages = const [],
    super.surcharges = const [],
    this.listRatings = const [],
    this.listVouchers = const [],
  }) : super(serviceId: id, type: CartType.package);

  @override
  String toString() {
    return "{id: $id, packages: ${packages.length} items: ${items.length}";
  }
}
