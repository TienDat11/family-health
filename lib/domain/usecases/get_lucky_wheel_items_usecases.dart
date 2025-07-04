import 'package:glasses/core/usecase.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/domain/repositories/lucky_wheel_repository.dart';

class GetLuckyWheelItemsUseCase
    extends UseCaseParams<List<PrizeEntity>, String> {
  final LuckyWheelRepository repository;
  String? _packageId;

  GetLuckyWheelItemsUseCase({required this.repository});

  @override
  void setParams(String params) {
    if (params.isEmpty) {
      throw Exception('Package ID cannot be empty');
    }
    _packageId = params;
  }

  @override
  Future<List<PrizeEntity>> exec() async {
    if (_packageId == null) {
      throw Exception('Package ID is not set');
    }
    return repository.getLuckyWheelItems(_packageId!);
  }
}
