import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/faq_category_model.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/entities/faq_category_entity.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';

class FaqRepositoryImpl extends FaqRepository {
  final ApiClient client;

  FaqRepositoryImpl({required this.client});

  @override
  Future<FaqListResponseModel> fetchFaq(String? faqId) async {
    Response response = await client.get(faqId == null
        ? ApiEndpoints.faq
        : '${ApiEndpoints.faq}?faqCategoryId=$faqId');
    FaqListResponseModel faq = FaqListResponseModel.fromJson(response.data);
    return faq;
  }

  @override
  Future<FaqListResponseModel> fetchFaqCommissionPolicy() async {
    Response response = await client.get('${ApiEndpoints.faq}?type=chinhSach');
    FaqListResponseModel faq = FaqListResponseModel.fromJson(response.data);
    return faq;
  }

  @override
  Future<List<FaqCategoryEntity>> fetchFaqCategories() async {
    final Response response = await client.get(ApiEndpoints.faqCategory);

    if (response.statusCode == 200) {
      final FaqCategoriesResponse faqResp =
          FaqCategoriesResponse.fromJson(response.data);

      final List<FaqCategoryEntity> entities =
          faqResp.data.map((model) => model.toEntity()).toList();

      return entities;
    } else {
      throw Exception('Failed to load FAQ categories: ${response.statusCode}');
    }
  }

  @override
  Future<List<FaqModel>> fetchLuckyNumberFaqs() async {
    Response response = await client.get('${ApiEndpoints.faq}?type=soMayMan');
    FaqListResponseModel faq = FaqListResponseModel.fromJson(response.data);
    return faq.data;
  }
}
