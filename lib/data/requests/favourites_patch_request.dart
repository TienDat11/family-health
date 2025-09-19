import 'package:glasses/domain/enums/favorite_type.dart';

class FavouritesPatchRequest {
  final bool isFavorite;
  final String userId;
  final FavouriteType type;
  final String? packageId;
  final String? monthComboId;
  final String? expertiseTechnicianId;

  const FavouritesPatchRequest({
    required this.isFavorite,
    required this.userId,
    required this.type,
    this.packageId,
    this.monthComboId,
    this.expertiseTechnicianId,
  });

  Map<String, dynamic> toJson() => {
        "isFavorite": isFavorite,
        "userId": userId,
        "type": type.label,
        "packageId": packageId,
        "monthComboId": monthComboId,
        "expertiseTechnicianId": expertiseTechnicianId,
      }..removeWhere((k, v) => v == null);
}
