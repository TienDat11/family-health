import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/data/models/lucky_wheel_item_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/prize_entity.dart';
import 'package:glasses/domain/repositories/lucky_wheel_repository.dart';

class LuckyWheelRepositoryImpl implements LuckyWheelRepository {
  final ApiClient client;

  LuckyWheelRepositoryImpl({required this.client});

  @override
  Future<List<PrizeEntity>> getLuckyWheelItems(String packageId) async {
    final response = await client
        .get('${ApiEndpoints.luckyNumberGifts}?packageId=$packageId');
    final Map<String, dynamic> responseData = response.data;
    final List<dynamic> jsonList = responseData['data'];
    final List<LuckyWheelItemModel> models =
        jsonList.map((json) => LuckyWheelItemModel.fromJson(json)).toList();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ApiListResponse<LuckyNumberModel>> getUserLuckyNumbers() async {
    final response = await client.get(ApiEndpoints.userLuckyNumbers);
    return ApiListResponse.fromJson(
      response.data,
      (json) => LuckyNumberModel.fromJson(json as Map<String, dynamic>),
    );
  }
}
