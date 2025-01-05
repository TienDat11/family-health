import 'package:glasses/domain/entities/combo_entity.dart';

class ComboListEntity {
  final String id;
  final String? thumbnail;
  final String title;
  final String price;
  final int numOfUsed;
  final int numOfMinutes;
  final double rating;
  final List<PackageComboEntity> packages;

  ComboListEntity({
    required this.id,
    this.thumbnail,
    required this.title,
    required this.price,
    required this.numOfUsed,
    required this.numOfMinutes,
    required this.rating,
    this.packages = const [],
  });
}
