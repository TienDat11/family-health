import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/service_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ServiceRepositoryImpl extends ServiceRepository {
  final ApiClient client;

  ServiceRepositoryImpl({required this.client});

  @override
  Future<List<PackageModel>> fetchPackageList(ServiceParams params) async {
    Response response = await client.get(ApiEndpoints.packages);
    LogUtils.d("${response.data}");
    return response.data.map((e) => PackageModel.fromJson(e)).toList();
  }

  @override
  Future<List<PackageModel>> fetchComboList(ServiceParams params) async {
    Response response = await client.get(ApiEndpoints.packages);
    return response.data.map((e) => PackageModel.fromJson(e)).toList();
  }
}
