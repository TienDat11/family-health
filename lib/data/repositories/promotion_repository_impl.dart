import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/promotion_model.dart';
import 'package:glasses/data/requests/get_promotion_params.dart';
import 'package:glasses/domain/entities/promotion_entity.dart';
import 'package:glasses/domain/repositories/promotion_repository.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';

class PromotionRepositoryImpl implements PromotionRepository {
  final ApiClient client;

  PromotionRepositoryImpl({required this.client});

  @override
  Future<List<PromotionEntity>> getPromotions({
    required GetPromotionsParams params,
    bool isActive = true,
  }) async {
    final query = {
      'packageId': params.packageId,
      'isActive': isActive.toString(),
    };

    final response =
        await client.get(ApiEndpoints.promotions, queryParameters: query);

    final rawData = response.data as Map<String, dynamic>;
    final List items = rawData['data'] ?? [];
    final models = items
        .map((e) => PromotionModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return models.map((m) => m.toEntity()).toList();
  }
}
