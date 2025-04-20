import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/rating_model.dart';
import 'package:glasses/data/requests/rating_request.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';

class RatingUseCase extends UseCaseParams<void, RatingRequest> {
  final RatingRepository repository;

  RatingUseCase({required this.repository});

  late RatingRequest params;

  @override
  Future<void> exec() async {
    LogUtils.methodIn();
    if (params.type == 'service') {
      if (params.serviceId == null) {
        throw Exception('serviceId cannot be null for service type');
      }
      await repository.submitRating(
        star: params.star,
        content: params.content,
        monthComboId: null,
        serviceId: params.serviceId!,
        type: params.type,
      );
    } else if (params.type == 'combo') {
      if (params.monthComboId == null) {
        throw Exception('monthComboId cannot be null for combo type');
      }
      await repository.submitRating(
        star: params.star,
        content: params.content,
        monthComboId: params.monthComboId!,
        serviceId: null,
        type: params.type,
      );
    } else {
      throw Exception('Invalid type: ${params.type}');
    }
  }

  @override
  void setParams(RatingRequest params) {
    this.params = params;
  }
}

class FetchRatingDetailUseCase {
  final RatingRepository repository;

  FetchRatingDetailUseCase({required this.repository});

  Future<RatingDetailEntity> call(String id) async {
    return await repository.fetchRatingDetail(id);
  }
}
