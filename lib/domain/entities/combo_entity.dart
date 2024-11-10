import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';

class PackageComboEntity extends CartItemEntity {
  @override
  final String id;
  final String? thumbnail;
  final String title;
  final int price;
  final int discount;
  final int numberUse;
  final int giveMore;

  PackageComboEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    this.price = 0,
    this.discount = 0,
    this.numberUse = 0,
    this.giveMore = 0,
  }) : super(
          id: id,
          thumbnail: thumbnail,
          title: title,
        );
}

class ComboEntity extends CartEntity {
  @override
  final String id;
  final String? thumbnail;
  final String title;
  final String description;
  final int numOfUsed;
  final double rating;
  final List<PackageComboEntity> packages;
  final ServiceEntity? service;

  ComboEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    required this.description,
    required this.numOfUsed,
    required this.rating,
    this.packages = const [],
    this.service,
  }) : super(
          id: id,
          type: CartType.package,
          title: title,
          thumbnail: thumbnail,
        );
}
