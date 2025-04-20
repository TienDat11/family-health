import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/rating_list_request.dart';
import 'package:glasses/data/responses/rating_list_response.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';

class RatingListUsecase extends UseCaseParams<RatingListResponse, RatingListRequest> {
  final RatingRepository repository;
  late RatingListRequest _params;

  RatingListUsecase({required this.repository});

  @override
  void setParams(RatingListRequest params) {
    _params = params;
  }

  @override
  Future<RatingListResponse> exec() async {
    return await repository.fetchRatingList(_params);
  }
}