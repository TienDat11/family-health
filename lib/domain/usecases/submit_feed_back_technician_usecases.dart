import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/rating_request.dart';
import 'package:glasses/data/requests/technician_review_feed_back_request.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class SubmitFeedBackTechnicianUsecases extends UseCaseParams<void, TechnicianReviewFeedBackRequest> {
  final RatingRepository repository;

  SubmitFeedBackTechnicianUsecases({required this.repository});

  late TechnicianReviewFeedBackRequest params;

  @override
  Future<void> exec() async {
    try {
      LogUtils.methodIn();
      repository.submitFeedBack(params);
    } catch(e) {
      throw Exception(e);
    }
  }

  @override
  void setParams(TechnicianReviewFeedBackRequest params) {
    this.params = params;
  }
}