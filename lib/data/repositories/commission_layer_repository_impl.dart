import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/commission_layer_model.dart';
import 'package:glasses/domain/entities/commission_layer_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/commission_layer_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class CommissionLayerRepositoryImpl implements CommissionLayerRepository {
  final ApiClient client;

  CommissionLayerRepositoryImpl({required this.client});

  @override
  Future<List<CommissionLayerEntity>> getCommissions({
    required UserType type,
  }) async {
    LogUtils.methodIn();
    try {
      final res = await client.get(
        ApiEndpoints.commissions,
        queryParameters: {'otherType': type.value},
      );
      final model = CommissionLayerListModel.fromJson(
        res.data as Map<String, dynamic>,
      );
      return model.toEntities();
    } finally {
      LogUtils.methodOut();
    }
  }
}
