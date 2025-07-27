import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';

class FaqCommissionPolicyUsecases extends UseCase<FaqListResponseModel> {
  final FaqRepository repository;

  FaqCommissionPolicyUsecases({required this.repository});

  @override
  Future<FaqListResponseModel> exec() {
    final response = repository.fetchFaqCommissionPolicy();
    return response;
  }
}
