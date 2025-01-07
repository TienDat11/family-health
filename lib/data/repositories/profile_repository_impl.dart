import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/profile_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ApiClient client;
  final StorageRepository localStorage;

  ProfileRepositoryImpl({
    required this.client,
    required this.localStorage,
  });

  late UserModel profile;

  @override
  Future<UserModel> getProfile() async {
    Response response = await client.get(ApiEndpoints.profile);
    LogUtils.d("[DATA]:: ${response.data}");
    profile = UserModel.fromJson(response.data);
    localStorage.setProfileRole(UserType.fromValue(profile.role));
    localStorage.setProfileId(profile.id);
    return profile;
  }

  @override
  String getUserId() => profile.id;

  @override
  Future<void> changePassword(
    String userId,
    ChangePasswordParams params,
  ) async {
    await client.post(
      ApiEndpoints.changePassword(userId),
      data: params.toJson(),
    );
    return Future.value();
  }

  @override
  Future<void> deleteProfile() {
    return client.post(ApiEndpoints.disableUsers, data: {
      "statusAccount": "disable",
    });
  }
  @override
  Future<void> changeProfileRepository(
    String userId,
    ChangeProfileParams params,
  ) async {
    final a = await client.patch(
      ApiEndpoints.changeProfileApiEndpoints(userId),
      data: params.toJson(),
    );
    print("hoangsự kiện ${a.data}");
    return Future.value();
  }
}
