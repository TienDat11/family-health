import 'package:get_it/get_it.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';

final domainLocator = GetIt.instance;
void setupDomainLocator() {
  // banner_use_cases
  domainLocator.registerLazySingleton<FetchAllBannerUseCase>(
    () => FetchAllBannerUseCase(repository: dataLocator()),
  );

  // profile_use_cases
  domainLocator.registerLazySingleton<ProfileGetUseCase>(
    () => ProfileGetUseCase(repository: dataLocator()),
  );

  domainLocator.registerFactory<LoginUseCase>(() {
    return LoginUseCase(
      repository: dataLocator(),
      localStorage: dataLocator(),
    );
  });

  domainLocator.registerFactory<RegisterUseCase>(() {
    return RegisterUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<RefreshTokenUseCase>(() {
    return RefreshTokenUseCase(
      repository: dataLocator(),
      localStorage: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<FetchServiceListUseCase>(() {
    return FetchServiceListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<ChangePasswordUseCase>(() {
    return ChangePasswordUseCase(
      repository: dataLocator(),
    );
  });
}
