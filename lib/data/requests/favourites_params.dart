import 'package:glasses/domain/enums/favorite_type.dart';

class CheckFavouriteParams {
  final String userId;
  final String? packageId;
  final String? monthComboId;
  final String? expertiseTechnicianId;
  final FavouriteType type;
  const CheckFavouriteParams(
      {required this.userId,
      this.packageId,
      this.expertiseTechnicianId,
      this.monthComboId,
      required this.type});
}
