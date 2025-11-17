import 'package:glasses/domain/entities/cart_entity.dart';
import 'package:glasses/domain/entities/combo_entity.dart';

class ComboListEntity extends CartEntity {
  final int numOfUsed;
  final int numOfMinutes;
  final double rating;
  final int countRating;
  final List<PackageComboEntity> packages;
  final String price;

  ComboListEntity({
    required super.id,
    super.thumbnail,
    required super.title,
    this.price = '0',
    required this.numOfUsed,
    required this.numOfMinutes,
    this.packages = const [],
    required this.rating,
    required this.countRating,
  }) : super(serviceId: id, type: CartType.combo);
}
