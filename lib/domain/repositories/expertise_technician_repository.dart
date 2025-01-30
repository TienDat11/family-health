import 'package:glasses/data/models/expertise_technician_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';

abstract class ExpertiseTechnicianRepository {
  Future<ApiListResponse<ExpertiseTechnicianModel>> fetchExpertiseTechnicians();
  Future<ExpertiseTechnicianModel> fetchTechnician(String id);
}
