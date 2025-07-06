import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/get_promotion_params.dart';
import 'package:glasses/domain/entities/promotion_entity.dart';
import 'package:glasses/domain/repositories/promotion_repository.dart';

class GetPromotionsUseCase
    extends UseCaseParams<List<PromotionEntity>, GetPromotionsParams> {
  final PromotionRepository repository;
  GetPromotionsParams? _params;

  GetPromotionsUseCase({required this.repository});

  @override
  void setParams(GetPromotionsParams params) {
    if (params.packageId.isEmpty) {
      throw Exception('packageId cannot be empty');
    }
    _params = params;
  }

  @override
  Future<List<PromotionEntity>> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }

    return repository.getPromotions(
      params: _params!,
      isActive: true,
    );
  }
}
