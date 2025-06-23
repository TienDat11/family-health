import 'package:glasses/domain/enums/favorite_type.dart';

class FavouritesRequest {
  final bool isFavorite;
  final String userId;
  final String? packageId;
  final String? expertiseTechnicianId;
  final String? monthComboId;
  final String type;

  FavouritesRequest(
      {required this.isFavorite,
      required this.userId,
      this.packageId,
      this.expertiseTechnicianId,
      this.monthComboId,
      required this.type});

  Map<String, dynamic> toJson() {
    return {
      'isFavorite': isFavorite,
      'userId': userId,
      'packageId': packageId,
      'expertiseTechnicianId': expertiseTechnicianId,
      'monthComboId': monthComboId,
      'type': type,
    };
  }
}
