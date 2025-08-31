import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';

abstract class LuckyNumberRepository {
  Future<LuckyNumberEntity?> getLuckyNumber(String luckyNumberId);
  Future<ApiListResponse<LuckyNumberModel>> getUserLuckyNumbers();
}
