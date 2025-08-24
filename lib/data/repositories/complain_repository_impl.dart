import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/technician_complain_model.dart';
import 'package:glasses/data/requests/create_complain_params.dart';
import 'package:glasses/domain/entities/complain_detail_entity.dart';
import 'package:glasses/domain/entities/technician_complain_entity.dart';
import 'package:glasses/domain/repositories/complain_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/data/models/complain_detail_model.dart';

class ComplainRepositoryImpl extends ComplainRepository {
  final ApiClient client;

  ComplainRepositoryImpl({required this.client});

  @override
  Future<void> createComplain({required CreateComplainParams params}) {
    LogUtils.methodIn(message: params.toJson().toString());
    return client.post(
      ApiEndpoints.orderComplain,
      data: params.toJson(),
    );
  }

  @override
  Future<List<TechnicianComplainEntity>> getOrderComplains(
      String? search) async {
    final response = await client.get(
      ApiEndpoints.orderComplain,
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

  @override
  Future<ComplainDetailEntity> getDetailComplain(
      {required String complainId}) async {
    final response =
        await client.get('${ApiEndpoints.orderComplain}/$complainId');
    return ComplainDetailModel.fromJson(response.data).toEntity();
  }
}
