import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/domain/repositories/profile_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ApiClient client;

  ProfileRepositoryImpl({required this.client});

  @override
  Future<UserModel> getProfile() async {
    Response response = await client.get(ApiEndpoints.profile);
    LogUtils.d("[DATA]:: ${response.data}");
    return UserModel.fromJson(response.data);
  }
}
