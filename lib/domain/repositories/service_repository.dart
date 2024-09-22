import 'package:glasses/data/models/service_model.dart';
import 'package:glasses/data/requests/service_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ServiceRepository {
  Future<ApiListResponse<ServiceModel>> fetchServiceList(ServiceParams params);
}
