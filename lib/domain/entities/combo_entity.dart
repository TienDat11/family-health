import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/rating_client_entity.dart';
import 'package:glasses/domain/entities/service_entity.dart';

class PackageComboEntity extends CartItemEntity {
  PackageComboEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    super.price = 0,
    super.discount = 0,
    super.numberUse = 0,
    super.giveMore = 0,
  });
}

class ComboEntity extends CartEntity {
  final String description;
  final int numOfUsed;
  final double rating;

  final List<PackageComboEntity> packages;
  final ServiceEntity? service;
  final List<RatingEntity> listRatings;
  final List<PackageServiceEntity> comboServices;

  ComboEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    required super.usageTime,
    required this.description,
    required this.numOfUsed,
    required this.rating,
    this.packages = const [],
    this.service,
    super.surcharges = const [],
    this.listRatings = const [],
    this.comboServices = const [],
  }) : super(serviceId: id, type: CartType.combo);
}
