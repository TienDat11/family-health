import 'package:glasses/data/models/package_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ServiceRepository {
  Future<ApiListResponse<PackageModel>> fetchPackageList(ServiceParams params);
  Future<ApiListResponse<PackageModel>> fetchComboList(ServiceParams params);
}
