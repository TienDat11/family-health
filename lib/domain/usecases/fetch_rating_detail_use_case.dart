import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/rating_detail_entity.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';

class FetchRatingDetailUseCase
    extends UseCaseParams<RatingDetailEntity, String> {
  final RatingRepository repository;
  String? _params;

  FetchRatingDetailUseCase({required this.repository});

  @override
  Future<RatingDetailEntity> exec() async {
    if (_params == null) {
      throw Exception('Params not set');
    }

    try {
      return await repository.fetchRatingDetail(_params!);
    } catch (e, stackTrace) {
      print('Error in FetchRatingDetailUseCase: $e');
      print('StackTrace: $stackTrace');
      rethrow;
    }
  }

  @override
  void setParams(String params) {
    _params = params;
  }
}
