import 'package:glasses/domain/entities/commission_layer_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';

abstract class CommissionLayerRepository {
  Future<List<CommissionLayerEntity>> getCommissions({required UserType type});
}
