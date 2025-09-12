import 'package:dio/dio.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/datasources/remote/api_endpoints.dart';
import 'package:glasses/data/models/user_model.dart';
import 'package:glasses/data/requests/change_password_params.dart';
import 'package:glasses/data/requests/change_profile_params.dart';
import 'package:glasses/domain/enums/user_type.dart';
import 'package:glasses/domain/repositories/profile_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/services/image_download_service.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/shared/utils/string_utils.dart';
import 'package:image_picker/image_picker.dart';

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
    UserType uRole = UserType.fromValue(profile.role);
    int? numOfJobs = profile.expertise?.model?.technicianServices?.length;
    if (uRole == UserType.technician) {
      localStorage.setNumOfJobs(numOfJobs);
      localStorage.setIsTechnicianOff(profile.isTechnicianOff);
    } else {
      localStorage.setIsTechnicianOff(false);
    }
    return profile;
  }

  @override
  String getUserId() => profile.id;

  @override
  Future<void> changePassword(
    String userId,
    ChangePasswordParams params,
  ) {
    LogUtils.methodIn(message: "${params.toJson()}");
    return client.post(
      ApiEndpoints.changePassword(userId),
      data: params.toJson(),
    );
  }

  @override
  Future<void> deleteProfile() {
    return client.post(ApiEndpoints.disableUsers, data: {
      "statusAccount": "disable",
    });
  }

  @override
  Future<UserModel> changeProfileRepository(
    String userId,
    ChangeProfileParams params,
  ) async {
    LogUtils.methodIn(message: "params.toJson(): ${params.toJson()}");
    final response = await client.patch(
      ApiEndpoints.changeProfileApiEndpoints(userId),
      data: params.toJson(),
    );

    return UserModel.fromJson(response.data);
  }

  @override
  Future<void> changeAvatar(String userId, XFile file) {
    return client.uploadImage(
      ApiEndpoints.changeAvatar(userId),
      filePath: file.path,
    );
  }

  @override
  Future<void> qrDownload() async {
    Response response = await client.get(
      ApiEndpoints.usersQrCodeDownload,
      options: Options(responseType: ResponseType.bytes),
    );
    await ImageDownloadService().saveHexImageToGallery(response.data);
  }

  @override
  Future<QRCodeModel> qrGenerator() async {
    Response response = await client.get(ApiEndpoints.usersQrCode);
    return QRCodeModel.fromJson(response.data);
  }
}
