import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/requests/create_complain_params.dart';
import 'package:glasses/domain/repositories/complain_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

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
}
