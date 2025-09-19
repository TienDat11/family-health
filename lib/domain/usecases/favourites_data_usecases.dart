import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/favourites_fetch_params.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/data/requests/favourites_patch_request.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
import 'package:glasses/domain/enums/favorite_type.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class CheckFavouritePackageUseCase
    extends UseCaseParams<FavouriteCheckEntity, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  late String _params;

  CheckFavouritePackageUseCase(
      {required this.repository, required this.storage});

  @override
  void setParams(String params) {
    LogUtils.d('CheckFavouritePackageUseCase.setParams: $params');
    _params = params;
  }

  @override
  Future<FavouriteCheckEntity> exec() async {
    String? userId = storage.getProfileId();
    LogUtils.d(
        'CheckFavouritePackageUseCase.exec: userId=$userId, packageId=$_params');
    if (userId == null) {
      throw Exception('User not logged in');
    }
    if (_params == null) {
      throw Exception('PackageId khong ton tai');
    }
    CheckFavouriteParams isCheckParams = CheckFavouriteParams(
        userId: userId, type: FavouriteType.singlePackage, packageId: _params);
    final result = await repository.checkFavouritePackage(isCheckParams);
    LogUtils.d('CheckFavouritePackageUseCase.exec: result=$result');
    return result;
  }
}

class CheckFavouriteComboUseCase
    extends UseCaseParams<FavouriteCheckEntity, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  late String _params;

  CheckFavouriteComboUseCase({required this.repository, required this.storage});

  @override
  void setParams(String params) {
    LogUtils.d('CheckFavouritePackageUseCase.setParams: $params');
    _params = params;
  }

  @override
  Future<FavouriteCheckEntity> exec() async {
    String? userId = storage.getProfileId();
    LogUtils.d(
        'CheckFavouritePackageUseCase.exec: userId=$userId, packageId=$_params');
    if (userId == null) {
      throw Exception('User not logged in');
    }
    if (_params == null) {
      throw Exception('PackageId khong ton tai');
    }
    CheckFavouriteParams isCheckParams = CheckFavouriteParams(
        userId: userId,
        type: FavouriteType.comboPackage,
        monthComboId: _params);
    final result = await repository.checkFavouritePackage(isCheckParams);
    LogUtils.d('CheckFavouritePackageUseCase.exec: result=$result');
    return result;
  }
}

class CheckFavouriteTechnicianUseCase
    extends UseCaseParams<FavouriteCheckEntity, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  late String _params;

  CheckFavouriteTechnicianUseCase(
      {required this.repository, required this.storage});

  @override
  void setParams(String params) {
    LogUtils.d('CheckFavouritePackageUseCase.setParams: $params');
    _params = params;
  }

  @override
  Future<FavouriteCheckEntity> exec() async {
    String? userId = storage.getProfileId();
    LogUtils.d(
        'CheckFavouritePackageUseCase.exec: userId=$userId, packageId=$_params');
    if (userId == null) {
      throw Exception('User not logged in');
    }
    if (_params == null) {
      throw Exception('PackageId khong ton tai');
    }
    CheckFavouriteParams isCheckParams = CheckFavouriteParams(
        userId: userId,
        type: FavouriteType.technician,
        expertiseTechnicianId: _params);
    final result = await repository.checkFavouritePackage(isCheckParams);
    LogUtils.d('CheckFavouritePackageUseCase.exec: result=$result');
    return result;
  }
}

class FetchFavouriteUserUseCase extends UseCase<List<FavouriteEntity>> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  FetchFavouriteUserUseCase({required this.repository, required this.storage});

  @override
  Future<List<FavouriteEntity>> exec() async {
    String? userId = storage.getProfileId();
    if (userId == null) {
      throw Exception('User not logged in');
    }
    FavoriteFetchParams params =
        FavoriteFetchParams(userId: userId, type: FavouriteType.singlePackage);
    final result = await repository.fetchFavouriteUser(params);
    LogUtils.d('FetchFavouriteUserUseCase.exec: result=$result');
    return result;
  }
}

class FetchFavouriteTechnicianUseCase extends UseCase<List<FavouriteEntity>> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  FetchFavouriteTechnicianUseCase(
      {required this.repository, required this.storage});

  @override
  Future<List<FavouriteEntity>> exec() async {
    String? userId = storage.getProfileId();
    if (userId == null) {
      throw Exception('User not logged in');
    }
    FavoriteFetchParams params =
        FavoriteFetchParams(userId: userId, type: FavouriteType.technician);
    final result = await repository.fetchFavouriteUser(params);
    LogUtils.d('FetchFavouriteUserUseCase.exec: result=$result');
    return result;
  }
}

class FetchFavouriteComboUseCase extends UseCase<List<FavouriteEntity>> {
  final FavouriteRepository repository;
  final StorageRepository storage;
  FetchFavouriteComboUseCase({required this.repository, required this.storage});

  @override
  Future<List<FavouriteEntity>> exec() async {
    String? userId = storage.getProfileId();
    if (userId == null) {
      throw Exception('User not logged in');
    }
    FavoriteFetchParams params =
        FavoriteFetchParams(userId: userId, type: FavouriteType.comboPackage);
    final result = await repository.fetchFavouriteUser(params);
    LogUtils.d('FetchFavouriteUserUseCase.exec: result=$result');
    return result;
  }
}

class StatelessCheckFavouritePackageUseCase
    extends StatelessUseCase<FavouriteCheckEntity, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;

  StatelessCheckFavouritePackageUseCase({
    required this.repository,
    required this.storage,
  });

  @override
  Future<FavouriteCheckEntity> exec(String params) async {
    String? userId = storage.getProfileId();
    if (userId == null) {
      throw Exception('User not logged in');
    }
    if (params == null) {
      throw Exception('PackageId khong ton tai');
    }
    CheckFavouriteParams isCheckParams = CheckFavouriteParams(
      userId: userId,
      type: FavouriteType.singlePackage,
      packageId: params,
    );
    final result = await repository.checkFavouritePackage(isCheckParams);
    return result;
  }
}

class StatelessCheckFavouriteTechnicianUseCase
    extends StatelessUseCase<FavouriteCheckEntity, String> {
  final FavouriteRepository repository;
  final StorageRepository storage;

  StatelessCheckFavouriteTechnicianUseCase({
    required this.repository,
    required this.storage,
  });

  @override
  Future<FavouriteCheckEntity> exec(String params) async {
    String? userId = storage.getProfileId();
    if (userId == null) {
      throw Exception('User not logged in');
    }
    if (params == null) {
      throw Exception('TechnicianId khong ton tai');
    }
    CheckFavouriteParams isCheckParams = CheckFavouriteParams(
      userId: userId,
      type: FavouriteType.technician,
      expertiseTechnicianId: params,
    );
    final result = await repository.checkFavouritePackage(isCheckParams);
    return result;
  }
}

class FavouriteUpdateParams {
  final String favouriteId;
  final FavouriteType type;
  final String targetId;
  final bool isFavorite;

  const FavouriteUpdateParams({
    required this.favouriteId,
    required this.type,
    required this.targetId,
    required this.isFavorite,
  });
}

class FavouriteUpdateUseCase
    extends UseCaseParams<void, FavouriteUpdateParams> {
  final FavouriteRepository repository;
  final StorageRepository storage;

  late FavouriteUpdateParams _params;

  FavouriteUpdateUseCase({
    required this.repository,
    required this.storage,
  });

  @override
  void setParams(FavouriteUpdateParams params) {
    _params = params;
  }

  @override
  Future<void> exec() async {
    try {
      final String? userId = storage.getProfileId();
      if (userId == null) {
        throw Exception('User not logged in');
      }

      final req = FavouritesPatchRequest(
        isFavorite: _params.isFavorite,
        userId: userId,
        type: _params.type,
        packageId: _params.type == FavouriteType.singlePackage
            ? _params.targetId
            : null,
        monthComboId: _params.type == FavouriteType.comboPackage
            ? _params.targetId
            : null,
        expertiseTechnicianId:
            _params.type == FavouriteType.technician ? _params.targetId : null,
      );

      await repository.updateFavourite(_params.favouriteId, req);
    } catch (e) {
      LogUtils.e('FavouriteUpdateUseCase error: $e');
      rethrow;
    }
  }
}
