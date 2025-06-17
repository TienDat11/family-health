import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/favourite_request.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/domain/repositories/fcm_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class OrderFavouriteSaveUsecase extends UseCaseParams<void, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  final FcmRepository deviceId;

  late String params;

  OrderFavouriteSaveUsecase({
    required this.repository,
    required this.storage,
    required this.deviceId,
  });

  @override
  void setParams(String params) {
    this.params = params;
  }

  @override
  Future<void> exec() async {
    try {
      final String? userId = storage.getProfileId();
      final String? fcmToken = await deviceId.getFcmToken();
      
      if (userId == null) {
        throw Exception('User not logged in');
      }
      
      if (fcmToken == null) {
        throw Exception('FCM token not available');
      }

      final request = FavouriteRequest(
        isFavorite: true,
        userId: userId,
        packageId: params,
        uuId: fcmToken,
      );
      
      await repository.orderFavouriteSave(request);
    } catch (e) {
      LogUtils.e('Error in OrderFavouriteSaveUsecase: ${e.toString()}');
      rethrow;
    }
  }
}
