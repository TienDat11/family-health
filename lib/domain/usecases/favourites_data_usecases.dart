import 'package:glasses/core/usecase.dart';
import 'package:glasses/data/requests/favourites_params.dart';
import 'package:glasses/domain/entities/favourites_entity.dart';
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
    LogUtils.d('CheckFavouritePackageUseCase.exec: userId=$userId, packageId=$_params');
    if (userId == null) {
      throw Exception('User not logged in');
    }
    if (_params == null) {
      throw Exception('PackageId khong ton tai');
    }
    CheckFavouriteParams isCheckParams =
        CheckFavouriteParams(userId: userId, packageId: _params);
    final result = await repository.checkFavouritePackage(isCheckParams);
    LogUtils.d('CheckFavouritePackageUseCase.exec: result=$result');
    return result;
  }
}

class FetchFavouriteUserUseCase
    extends UseCaseParams<List<FavouriteEntity>, String> {
  final FavouriteRepository repository;

  late String _userId;

  FetchFavouriteUserUseCase({required FavouriteRepository repository})
      : repository = repository;

  @override
  void setParams(String params) {
    LogUtils.d('FetchFavouriteUserUseCase.setParams: $params');
    _userId = params;
  }

  @override
  Future<List<FavouriteEntity>> exec() async {
    LogUtils.d('FetchFavouriteUserUseCase.exec: userId=$_userId');
    if (_userId.isEmpty) {
      throw Exception('UserId not provided');
    }
    final result = await repository.fetchFavouriteUser(_userId);
    LogUtils.d('FetchFavouriteUserUseCase.exec: result=$result');
    return result;
  }
}
