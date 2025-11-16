import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/technician_complain_model.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/repositories/technician_complain_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class TechnicianComplainRepositoryImpl extends TechnicianComplainRepository {
  final ApiClient client;

  TechnicianComplainRepositoryImpl({required this.client});

  @override
  Future<List<TechnicianComplainEntity>> getTechnicianComplains(
    String? search, {
    DateTime? dateRequest,
    String? responseStatus,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (search?.isNotEmpty == true) queryParameters['search'] = search;
    if (dateRequest != null) queryParameters['dateRequest'] = dateRequest.toIso8601String();
    if (responseStatus != null) queryParameters['responseStatus'] = responseStatus;

    LogUtils.d('[TechnicianComplainRepository] API Path: ${ApiEndpoints.technicianComplains}, Params: $queryParameters');

    final response = await client.get(
      ApiEndpoints.technicianComplains,
      queryParameters: queryParameters,
    );
    final List<dynamic> data = response.data['data'] ?? [];
    return data
        .map((e) => TechnicianComplainModel.fromJson(e as Map<String, dynamic>)
            .toEntity())
        .toList();
  }
}
