import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/entities/faq_category_entity.dart';

abstract class FaqRepository {
  Future<FaqListResponseModel> fetchFaq(String faqId);
  Future<List<FaqCategoryEntity>> fetchFaqCategories();
  Future<FaqListResponseModel> fetchFaqCommissionPolicy();
  Future<List<FaqModel>> fetchLuckyNumberFaqs();
}
