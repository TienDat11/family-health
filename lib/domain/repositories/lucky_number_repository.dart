import 'package:glasses/domain/entities/lucky_number_entity.dart';

abstract class LuckyNumberRepository {
  Future<LuckyNumberEntity?> getLuckyNumber(String luckyNumberId);
}
