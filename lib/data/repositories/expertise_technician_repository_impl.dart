import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/expertise_technician_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ExpertiseTechnicianRepositoryImpl extends ExpertiseTechnicianRepository {
  final ApiClient client;

  ExpertiseTechnicianRepositoryImpl({required this.client});

  @override
  Future<ApiListResponse<ExpertiseTechnicianModel>>
      fetchExpertiseTechnicians() async {
    Response response = await client.get(ApiEndpoints.technicians);
    LogUtils.d("[DATA]:: ${response.data}");
    return ApiListResponse.fromJson(
      response.data,
      (e) => ExpertiseTechnicianModel.fromJson(e as Map<String, dynamic>),
    );
  }

  @override
  Future<ExpertiseTechnicianModel> fetchTechnician(String id) async {
    Response response = await client.get("${ApiEndpoints.technicians}/$id");
    return ExpertiseTechnicianModel.fromJson(response.data);
  }
}
