import 'package:glasses/domain/entities/cart_entity.dart';

class PackageServiceOptionEntity extends CartItemOptionEntity {
  final String id;
  final String title;
  final int price;
  final int discount;

  PackageServiceOptionEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.discount,
  }) : super(id: id);
}

class PackageServiceEntity extends CartItemEntity {
  final String id;
  final String? thumbnail;
  final String title;
  final List<PackageServiceOptionEntity> options;

  PackageServiceEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    this.options = const [],
  }) : super(id: id);
}

class ServiceEntity extends CartEntity {
  @override
  final String id;
  final String? thumbnail;
  final String title;
  final String description;
  final int numOfUsed;
  final double rating;
  final List<PackageServiceEntity> packages;

  ServiceEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    required this.description,
    required this.numOfUsed,
    required this.rating,
    this.packages = const [],
  }) : super(id: id, type: CartType.package);

  @override
  String toString() {
    return "{id: $id, packages: ${packages.length} items: ${items.length}";
  }
}
