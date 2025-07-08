import 'package:glasses/data/requests/get_promotion_params.dart';
import 'package:glasses/domain/entities/promotion_entity.dart';

abstract class PromotionRepository {
  Future<List<PromotionEntity>> getPromotions({
    required GetPromotionsParams params,
    bool isActive = true,
  });
}
