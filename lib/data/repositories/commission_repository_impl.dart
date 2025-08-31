import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/commission_model.dart';
import 'package:glasses/domain/entities/commission_tier_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/commission_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';

class CommissionRepositoryImpl implements CommissionRepository {
  final ApiClient client;
  CommissionRepositoryImpl({required this.client});

  @override
  Future<List<CommissionTierEntity>> getCommissions(
      {required UserType type}) async {
    LogUtils.methodIn();
    try {
      final res = await client.get(
        ApiEndpoints.commissions,
        queryParameters: {'type': type.value},
      );
      final model =
          CommissionListModel.fromJson(res.data as Map<String, dynamic>);
      return model.toEntities();
    } finally {
      LogUtils.methodOut();
    }
  }
}
