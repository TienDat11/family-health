import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/favourites_request.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/domain/repositories/fcm_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class OrderFavouriteSaveUsecase extends UseCaseParams<void, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;

  late String params;

  OrderFavouriteSaveUsecase({
    required this.repository,
    required this.storage,
  });

  @override
  void setParams(String params) {
    this.params = params;
  }

  @override
  Future<void> exec() async {
    try {
      final String? userId = storage.getProfileId();

      if (userId == null) {
        throw Exception('User not logged in');
      }

      final request = FavouritesRequest(
        isFavorite: true,
        userId: userId,
        packageId: params,
        type: FavouriteType.singlePackage.label,
      );

      await repository.orderFavouriteSave(request);
    } catch (e) {
      LogUtils.e('Error in OrderFavouriteSaveUsecase: ${e.toString()}');
      rethrow;
    }
  }
}

class TechnicianFavouriteSaveUsecase extends UseCaseParams<void, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;

  late String params;

  TechnicianFavouriteSaveUsecase({
    required this.repository,
    required this.storage,
  });

  @override
  void setParams(String params) {
    this.params = params;
  }

  @override
  Future<void> exec() async {
    try {
      final String? userId = storage.getProfileId();

      if (userId == null) {
        throw Exception('User not logged in');
      }

      final request = FavouritesRequest(
          isFavorite: true,
          userId: userId,
          expertiseTechnicianId: params,
          type: FavouriteType.technician.label);

      await repository.orderFavouriteSave(request);
    } catch (e) {
      LogUtils.e('Error in OrderFavouriteSaveUsecase: ${e.toString()}');
      rethrow;
    }
  }
}

class MonthComboFavouriteSaveUsecase extends UseCaseParams<void, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;

  late String params;

  MonthComboFavouriteSaveUsecase({
    required this.repository,
    required this.storage,
  });

  @override
  void setParams(String params) {
    this.params = params;
  }

  @override
  Future<void> exec() async {
    try {
      final String? userId = storage.getProfileId();

      if (userId == null) {
        throw Exception('User not logged in');
      }

      final request = FavouritesRequest(
          isFavorite: true,
          userId: userId,
          monthComboId: params,
          type: FavouriteType.comboPackage.label);

      await repository.orderFavouriteSave(request);
    } catch (e) {
      LogUtils.e('Error in OrderFavouriteSaveUsecase: ${e.toString()}');
      rethrow;
    }
  }
}
