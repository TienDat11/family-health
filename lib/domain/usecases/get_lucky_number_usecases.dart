import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/repositories/lucky_number_repository.dart';

class GetLuckyNumberUseCase extends UseCaseParams<LuckyNumberEntity?, String> {
  final LuckyNumberRepository repository;
  String? luckyNumberId;

  GetLuckyNumberUseCase({required this.repository});

  @override
  void setParams(String orderId) {
    if (orderId.isEmpty) {
      throw Exception('luckyNumberIds cannot be empty');
    }
    luckyNumberId = orderId;
  }

  @override
  Future<LuckyNumberEntity?> exec() async {
    if (luckyNumberId == null) {
      throw Exception('luckyNumberIds is not set');
    }
    return await repository.getLuckyNumber(luckyNumberId!);
  }
}

class GetUserLuckyNumberUseCase extends UseCase<List<LuckyNumberEntity>> {
  final LuckyNumberRepository repository;
  GetUserLuckyNumberUseCase({required this.repository});

  @override
  Future<List<LuckyNumberEntity>> exec() async {
    final response = await repository.getUserLuckyNumbers();
    return response.items
        .map((e) => e.toEntityOrNull())
        .whereType<LuckyNumberEntity>()
        .toList();
  }
}
