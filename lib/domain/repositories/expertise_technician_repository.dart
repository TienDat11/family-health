import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/models/expertise_technician_distance_response_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ExpertiseTechnicianRepository {
  Future<ApiListResponse<ExpertiseTechnicianModel>> fetchExpertiseTechnicians();
  Future<ExpertiseTechnicianModel> fetchTechnician(String id);
  Future<ExpertiseTechnicianDistanceResponseModel> fetchExpertiseTechniciansWithDistance({
    double? currentLat,
    double? currentLon,
    String? search,
  });
}
