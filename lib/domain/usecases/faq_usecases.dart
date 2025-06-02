import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';

class FaqUsecases extends UseCase<FaqListResponseModel> {
  final FaqRepository repository;

  FaqUsecases({required this.repository});

  @override
  Future<FaqListResponseModel> exec() async {
    return await repository.fetchFaq();
  }
}
