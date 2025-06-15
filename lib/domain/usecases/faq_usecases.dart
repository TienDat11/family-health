import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';

class FaqUsecases extends UseCaseParams<FaqListResponseModel, String> {
  final FaqRepository repository;
  late String? faqId;
  FaqUsecases({required this.repository});

  @override
  Future<FaqListResponseModel> exec() async {
    return await repository.fetchFaq(faqId!);
  }

  @override
  void setParams(String params) {
    faqId = params;
  }
}
