import 'package:glasses/domain/entities/cart_entity.dart';

class PackageServiceOptionEntity extends CartItemOptionEntity {
  final int percent;
  PackageServiceOptionEntity({
    required super.id,
    required super.title,
    required super.price,
    required super.discount,
    this.percent = 0,
  });
}

class PackageServiceEntity extends CartItemEntity {
  final List<PackageServiceOptionEntity> options;

  PackageServiceEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    this.options = const [],
  });
}

class ServiceEntity extends CartEntity {
  final String description;
  final int numOfUsed;
  final double rating;
  final List<PackageServiceEntity> packages;

  ServiceEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    required this.description,
    required this.numOfUsed,
    required this.rating,
    this.packages = const [],
    super.surcharges = const [],
  }) : super(
          type: CartType.package,
        );

  @override
  String toString() {
    return "{id: $id, packages: ${packages.length} items: ${items.length}";
  }
}
