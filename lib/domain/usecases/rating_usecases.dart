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
    await repository.submitRating(params);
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
