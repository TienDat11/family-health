import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/service_repository.dart';

class ServiceRepositoryImpl extends ServiceRepository {
  final ApiClient client;

  ServiceRepositoryImpl({required this.client});

  @override
  Future<ApiListResponse<ServiceModel>> fetchServiceList(
    ServiceParams params,
  ) async {
    Response response = await client.get(ApiEndpoints.banners);
    return ApiListResponse.fromJson(
      response.data,
      (json) => ServiceModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
