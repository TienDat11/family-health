import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/commission_layer_entity.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/commission_layer_repository.dart';

class GetCommissionLayersUseCase
    extends StatelessUseCase<List<CommissionLayerEntity>, UserType> {
  final CommissionLayerRepository repository;

  GetCommissionLayersUseCase({required this.repository});

  @override
  Future<List<CommissionLayerEntity>> exec(UserType params) {
    return repository.getCommissions(type: params);
  }
}
