import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/faq_model.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';

class FaqRepositoryImpl extends FaqRepository {
  final ApiClient client;

  FaqRepositoryImpl({required this.client});

  @override
  Future<FaqListResponseModel> fetchFaq() async {
    Response response = await client.get(ApiEndpoints.faq);
    FaqListResponseModel faq = FaqListResponseModel.fromJson(response.data);
    return faq;
  }
}
