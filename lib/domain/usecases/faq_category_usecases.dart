import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/entities/faq_category_entity.dart';
import 'package:glasses/domain/entities/faq_entity.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';

class FaqCategoryUsecases extends UseCase<List<FaqCategoryEntity>> {
  final FaqRepository repository;

  FaqCategoryUsecases({required this.repository});

  @override
  Future<List<FaqCategoryEntity>> exec() async {
    return await repository.fetchFaqCategories();
  }
}

class LuckyNumberFAQUseCase extends UseCase<List<FAQEntity>> {
  final FaqRepository repository;

  LuckyNumberFAQUseCase({required this.repository});

  @override
  Future<List<FAQEntity>> exec() async {
    final results = await repository.fetchLuckyNumberFaqs();
    return results.map((e) => e.toEntity()).toList();
  }
}
