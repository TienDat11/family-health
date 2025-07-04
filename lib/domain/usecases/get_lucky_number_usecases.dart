import 'package:glasses/core/usecase.dart';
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
