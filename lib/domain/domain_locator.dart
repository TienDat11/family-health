import 'package:get_it/get_it.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/domain/usecases/chat_usecase.dart';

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

  domainLocator.registerFactory<ForgotPassUseCase>(() {
    return ForgotPassUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<CheckOtpUseCase>(() {
    return CheckOtpUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ResetPasswordUsecase>(() {
    return ResetPasswordUsecase(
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

  domainLocator.registerLazySingleton<FetchComboListUseCase>(() {
    return FetchComboListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<FetchPackageDetailUseCase>(() {
    return FetchPackageDetailUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<FetchPackageServiceItemUseCase>(() {
    return FetchPackageServiceItemUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<FetchComboDetailUseCase>(() {
    return FetchComboDetailUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchChatListUseCase>(() {
    return FetchChatListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<DeleteConversationUseCase>(() {
    return DeleteConversationUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<SearchConversationUseCase>(() {
    return SearchConversationUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<SendMessageUseCase>(() {
    return SendMessageUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchConversationUseCase>(() {
    return FetchConversationUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<ChangePasswordUseCase>(() {
    return ChangePasswordUseCase(
      repository: dataLocator(),
    );
  });

  // cart
  domainLocator.registerLazySingleton<InitialCartUseCase>(() {
    return InitialCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<AddToCartUseCase>(() {
    return AddToCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<UpdateCartUseCase>(() {
    return UpdateCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<DeleteFromCartUseCase>(() {
    return DeleteFromCartUseCase(
      repository: dataLocator(),
    );
  });

  // technicians
  domainLocator.registerLazySingleton<GetTechnicianListUseCase>(() {
    return GetTechnicianListUseCase(
      repository: dataLocator(),
    );
  });

  // addresses
  domainLocator.registerLazySingleton<FetchPaymentAddressUseCase>(() {
    return FetchPaymentAddressUseCase(
      repository: dataLocator(),
    );
  });

  // orders
  domainLocator.registerFactory<FetchOrderListUseCase>(() {
    return FetchOrderListUseCase(
      repository: dataLocator(),
    );
  });
}
