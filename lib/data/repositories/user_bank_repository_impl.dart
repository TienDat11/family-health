import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_bank_model.dart';
import 'package:glasses/data/requests/create_user_bank_params.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/entities/user_bank_entity.dart';
import 'package:glasses/domain/repositories/user_bank_repository.dart';

class UserBankRepositoryImpl extends UserBankRepository {
  int _totalElements = 0;
  final List<UserBankModel> _entities = [];

  final ApiClient client;

  UserBankRepositoryImpl({
    required this.client,
  });

  @override
  List<UserBankEntity> get entities {
    return _entities.map((e) => e.toEntity()).toList();
  }

  @override
  Future<UserBankModel> getUserBankBy({required String id}) async {
    Response response = await client.get("${ApiEndpoints.banks}/$id");
    return UserBankModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<ApiListResponse<UserBankModel>> getUserBanks() async {
    Response response = await client.get(ApiEndpoints.banks);
    final results = ApiListResponse.fromJson(
      response.data,
      (json) => UserBankModel.fromJson(json as Map<String, dynamic>),
    );

    _totalElements = results.totalElements;
    _entities.addAll(results.items);

    return results;
  }

  @override
  int get totalElements => _totalElements;

  @override
  Future<UserBankModel> createUserBank({
    required CreateUserBankParams params,
  }) async {
    Response response = await client.post(
      ApiEndpoints.createBanks,
      data: params.toJson(),
    );
    return UserBankModel.fromJson(response.data as Map<String, dynamic>);
  }
}
