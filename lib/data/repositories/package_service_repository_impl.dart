import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/domain/repositories/package_service_repository.dart';

class PackageServiceRepositoryImpl extends PackageServiceRepository {
  final ApiClient client;

  PackageServiceRepositoryImpl({required this.client});

  @override
  Future<ServiceModel> fetchPackage({required String id}) async {
    Response response = await client.get("${ApiEndpoints.services}/$id");
    return ServiceModel.fromJson(response.data as Map<String, dynamic>);
  }
}
