import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/prize_entity.dart';

abstract class LuckyWheelRepository {
  Future<List<PrizeEntity>> getLuckyWheelItems(String packageId);
  Future<ApiListResponse<LuckyNumberModel>> getUserLuckyNumbers();
}
