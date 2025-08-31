import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/commission_tier_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/commission_repository.dart';

class GetCommissionsUseCase
    extends StatelessUseCase<List<CommissionTierEntity>, UserType> {
  final CommissionRepository repository;

  GetCommissionsUseCase({required this.repository});

  @override
  Future<List<CommissionTierEntity>> exec(UserType params) {
    return repository.getCommissions(type: params);
  }
}
