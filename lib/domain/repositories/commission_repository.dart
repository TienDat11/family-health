import 'package:glasses/domain/entities/commission_tier_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';

abstract class CommissionRepository {
  Future<List<CommissionTierEntity>> getCommissions({required UserType type});
}
