import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/technician_complain_model.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/repositories/technician_complain_repository.dart';

class TechnicianComplainRepositoryImpl extends TechnicianComplainRepository {
  final ApiClient client;

  TechnicianComplainRepositoryImpl({required this.client});

  @override
  Future<List<TechnicianComplainEntity>> getTechnicianComplains(
      String? search) async {
    final response = await client.get(
      ApiEndpoints.technicianComplains,
      queryParameters: {
        if (search?.isNotEmpty == true) 'search': search,
      },
    );
    final List<dynamic> data = response.data['data'] ?? [];
    return data
        .map((e) => TechnicianComplainModel.fromJson(e as Map<String, dynamic>)
            .toEntity())
        .toList();
  }
}
