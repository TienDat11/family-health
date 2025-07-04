import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/lucky_number_model.dart';
import 'package:glasses/domain/entities/lucky_number_entity.dart';
import 'package:glasses/domain/repositories/lucky_number_repository.dart';

class LuckyNumberRepositoryImpl implements LuckyNumberRepository {
  final ApiClient client;

  LuckyNumberRepositoryImpl({required this.client});

  @override
  Future<LuckyNumberEntity?> getLuckyNumber(String luckyNumberId) async {
    final response = await client.get(
      '${ApiEndpoints.luckyNumber}/$luckyNumberId',
    );

    final json = response.data as Map<String, dynamic>;

    final model = LuckyNumberModel.fromJson(json);

    return model.toEntityOrNull();
  }
}
