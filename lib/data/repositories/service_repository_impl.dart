import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/combo_model.dart';
import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/service_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ServiceRepositoryImpl extends ServiceRepository {
  final ApiClient client;

  ServiceRepositoryImpl({required this.client});

  @override
  Future<ApiListResponse<PackageModel>> fetchPackageList(
    ServiceParams params,
  ) async {
    Response response = await client.get(
      ApiEndpoints.packages,
      queryParameters: params.toJson(),
    );
    LogUtils.d("${response.data}");
    return ApiListResponse.fromJson(
      response.data,
      (e) => PackageModel.fromJson(e as Map<String, dynamic>),
    );
  }

  @override
  Future<PackageModel> fetchPackage({required String id}) async {
    Response response = await client.get("${ApiEndpoints.packages}/$id");
    LogUtils.d("${response.data}");
    return PackageModel.fromJson(response.data);
  }

  @override
  Future<ApiListResponse<ComboModel>> fetchComboList(
    ServiceParams params,
  ) async {
    Response response = await client.get(
      ApiEndpoints.combos,
      queryParameters: params.toJson(),
    );
    LogUtils.d("${response.data}");
    return ApiListResponse.fromJson(
      response.data,
      (e) => ComboModel.fromJson(e as Map<String, dynamic>),
    );
  }

  @override
  Future<ComboModel> fetchCombo({required String id}) async {
    Response response = await client.get("${ApiEndpoints.combos}/$id");
    LogUtils.d("${response.data}");
    return ComboModel.fromJson(response.data);
  }

  @override
  Future<ApiListResponse<ServiceModel>> fetchRegistrationServiceList(
    ServiceParams params,
  ) async {
    Response response = await client.get(
      ApiEndpoints.registrationServices,
      queryParameters: params.toJson(),
    );
    LogUtils.d("${response.data}");
    return ApiListResponse.fromJson(
      response.data,
      (e) => ServiceModel.fromJson(e as Map<String, dynamic>),
    );
  }

  @override
  Future postRegistrationServiceList(RegistrationServiceParams params) {
    LogUtils.d("msg: ${params.toJson()}");
    return client.post(
      ApiEndpoints.technicianServiceRegister,
      data: params.toJson(),
    );
  }

  @override
  Future updateRegistrationServiceList({
    required String expertiseId,
    required UpdateRegistrationServiceParams params,
  }) {
    return client.patch(
      '${ApiEndpoints.technicians}/expertise/$expertiseId',
      data: params.toJson(),
    );
  }

  @override
  Future removeRegistrationServiceList({
    required String serviceTypeTechnicianId,
  }) {
    return client.patch(
      '${ApiEndpoints.technicians}/get-out/$serviceTypeTechnicianId',
    );
  }
}
