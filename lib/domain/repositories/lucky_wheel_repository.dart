import 'package:glasses/domain/entities/prize_entity.dart';

abstract class LuckyWheelRepository {
  Future<List<PrizeEntity>> getLuckyWheelItems(String packageId);
}
