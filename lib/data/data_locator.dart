import 'package:get_it/get_it.dart';
import 'package:glasses/data/datasources/local/database_helper.dart';
import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/repositories/accumulate_repository_impl.dart';
import 'package:glasses/data/repositories/address_repository_impl.dart';
import 'package:glasses/data/repositories/auth_repository_impl.dart';
import 'package:glasses/data/repositories/banner_repository_impl.dart';
import 'package:glasses/data/repositories/cart_repository_impl.dart';
import 'package:glasses/data/repositories/commission_layer_repository_impl.dart';
import 'package:glasses/data/repositories/commission_repository_impl.dart';
import 'package:glasses/data/repositories/complain_repository_impl.dart';
import 'package:glasses/data/repositories/expertise_technician_repository_impl.dart';
import 'package:glasses/data/repositories/faq_repository_impl.dart';
import 'package:glasses/data/repositories/favourite_repository_impl.dart';
import 'package:glasses/data/repositories/fcm_repository_impl.dart';
import 'package:glasses/data/repositories/lucky_number_repository_impl.dart';
import 'package:glasses/data/repositories/lucky_wheel_repository_impl.dart';
import 'package:glasses/data/repositories/notification_repository_impl.dart';
import 'package:glasses/data/repositories/order_repository_impl.dart';
import 'package:glasses/data/repositories/package_service_repository_impl.dart';
import 'package:glasses/data/repositories/promotion_repository_impl.dart';
import 'package:glasses/data/repositories/province_repository_impl.dart';
import 'package:glasses/data/repositories/rating_repository_impl.dart';
import 'package:glasses/data/repositories/service_combo_detail_rating_count_repository_impl.dart';
import 'package:glasses/data/repositories/service_repository_impl.dart';
import 'package:glasses/data/repositories/chat_repository_imp.dart';
import 'package:glasses/data/repositories/storage_repository_impl.dart';
import 'package:glasses/data/repositories/profile_repository_impl.dart';
import 'package:glasses/data/repositories/technician_repository_impl.dart';
import 'package:glasses/data/repositories/technician_schedule_repository_impl.dart';
import 'package:glasses/data/repositories/transaction_repository_impl.dart';
import 'package:glasses/data/repositories/upgrade_account_repository_impl.dart';
import 'package:glasses/data/repositories/user_bank_repository_impl.dart';
import 'package:glasses/data/repositories/technician_statistics_repository_impl.dart';
import 'package:glasses/data/repositories/voucher_repository_impl.dart';
import 'package:glasses/data/repositories/technician_complain_repository_impl.dart';
import 'package:glasses/domain/repositories/commission_layer_repository.dart';
import 'package:glasses/domain/repositories/commission_repository.dart';
import 'package:glasses/domain/repositories/technician_repository.dart';
import 'package:glasses/domain/repositories/technician_schedule_repository.dart';
import 'package:glasses/domain/repositories/upgrade_account_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:glasses/domain/usecases/fetch_rating_detail_use_case.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/domain/repositories/accumulate_repository.dart';
import 'package:glasses/domain/repositories/address_repository.dart';
import 'package:glasses/domain/repositories/auth_repository.dart';
import 'package:glasses/domain/repositories/banner_repository.dart';
import 'package:glasses/domain/repositories/cart_repository.dart';
import 'package:glasses/domain/repositories/complain_repository.dart';
import 'package:glasses/domain/repositories/expertise_technician_repository.dart';
import 'package:glasses/domain/repositories/faq_repository.dart';
import 'package:glasses/domain/repositories/favourite_repository.dart';
import 'package:glasses/domain/repositories/fcm_repository.dart';
import 'package:glasses/domain/repositories/lucky_number_repository.dart';
import 'package:glasses/domain/repositories/lucky_wheel_repository.dart';
import 'package:glasses/domain/repositories/notification_repository.dart';
import 'package:glasses/domain/repositories/order_repository.dart';
import 'package:glasses/domain/repositories/package_service_repository.dart';
import 'package:glasses/domain/repositories/promotion_repository.dart';
import 'package:glasses/domain/repositories/province_repository.dart';
import 'package:glasses/domain/repositories/rating_repository.dart';
import 'package:glasses/domain/repositories/service_combo_detail_rating_count_repository.dart';
import 'package:glasses/domain/repositories/service_repository.dart';
import 'package:glasses/domain/repositories/chat_repository.dart';
import 'package:glasses/domain/repositories/storage_repository.dart';
import 'package:glasses/domain/repositories/profile_repository.dart';
import 'package:glasses/domain/repositories/transaction_repository.dart';
import 'package:glasses/domain/repositories/user_bank_repository.dart';
import 'package:glasses/domain/repositories/technician_statistics_repository.dart';
import 'package:glasses/domain/repositories/voucher_repository.dart';
import 'package:glasses/domain/repositories/technician_complain_repository.dart';

final dataLocator = GetIt.instance;
Future<void> setupDataLocator() async {
  final preferences = await SharedPreferences.getInstance();
  // storage
  dataLocator.registerLazySingleton<SharedPreferences>(() {
    return preferences;
  });

  dataLocator.registerLazySingleton<DatabaseHelper>(() {
    return DatabaseHelper();
  });

  // api_client
  dataLocator.registerFactory<ApiClient>(() {
    return ApiClient(storage: dataLocator());
  });
  // banner_repository
  dataLocator.registerLazySingleton<BannerRepository>(
    () => BannerRepositoryImpl(client: dataLocator()),
  );
  dataLocator.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      client: dataLocator(),
      localStorage: dataLocator(),
    ),
  );
  dataLocator.registerLazySingleton<AuthRepository>(() {
    return AuthRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<StorageRepository>(() {
    return StorageRepositoryImpl(
      preferences: dataLocator(),
    );
  });

  dataLocator.registerLazySingleton<ServiceRepository>(() {
    return ServiceRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<PackageServiceRepository>(() {
    return PackageServiceRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<ChatRepository>(() {
    return ChatRepositoryImp(client: dataLocator());
  });

  dataLocator.registerLazySingleton<CartRepository>(() {
    return CartRepositoryImpl(
      db: dataLocator(),
      storage: dataLocator(),
    );
  });

  dataLocator.registerLazySingleton<ExpertiseTechnicianRepository>(() {
    return ExpertiseTechnicianRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<AddressRepository>(() {
    return AddressRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<ProvinceRepository>(() {
    return ProvinceRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<OrderRepository>(() {
    return OrderRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<VoucherRepository>(() {
    return VoucherRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<AccumulateRepository>(() {
    return AccumulateRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<RatingRepository>(
    () => RatingRepositoryImpl(
      client: dataLocator(),
    ),
  );

  dataLocator
      .registerLazySingleton<ServiceComboDetailRatingCountRepository>(() {
    return ServiceComboDetailRatingCountRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<FetchRatingDetailUseCase>(
      () => FetchRatingDetailUseCase(repository: dataLocator()));

  dataLocator.registerFactory<UserBankRepository>(
    () => UserBankRepositoryImpl(client: dataLocator()),
  );

  dataLocator.registerFactory<TransactionRepository>(
    () => TransactionRepositoryImpl(client: dataLocator()),
  );

  dataLocator.registerFactory<ComplainRepository>(
    () => ComplainRepositoryImpl(client: dataLocator()),
  );
  dataLocator.registerLazySingleton<TechnicianStatisticsRepository>(() {
    return TechnicianStatisticsRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<FaqRepository>(() {
    return FaqRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<FcmRepository>(
    () => FcmRepositoryImpl(),
  );
  dataLocator.registerLazySingleton<NotificationRepository>(() {
    return NotificationRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerLazySingleton<FavouriteRepository>(() {
    return FavouriteRepositoryImpl(client: dataLocator());
  });

  dataLocator.registerFactory<TechnicianComplainRepository>(
    () => TechnicianComplainRepositoryImpl(client: dataLocator()),
  );
  dataLocator.registerFactory<LuckyWheelRepository>(
    () => LuckyWheelRepositoryImpl(client: dataLocator()),
  );

  dataLocator.registerCachedFactory<LuckyNumberRepository>(
    () => LuckyNumberRepositoryImpl(client: dataLocator()),
  );

  dataLocator.registerLazySingleton<LocationServices>(
    () => LocationServices(),
  );

  dataLocator.registerCachedFactory<PromotionRepository>(
    () => PromotionRepositoryImpl(client: dataLocator()),
  );

  dataLocator.registerLazySingleton<UpgradeAccountRepository>(
    () => UpgradeAccountRepositoryImpl(client: dataLocator()),
  );
  dataLocator.registerLazySingleton<TechnicianRepository>(
    () => TechnicianRepositoryImpl(
      apiClient: dataLocator(),
      storage: dataLocator(),
    ),
  );
  dataLocator.registerLazySingleton<CommissionRepository>(
    () => CommissionRepositoryImpl(client: dataLocator<ApiClient>()),
  );
  dataLocator.registerCachedFactory<CommissionLayerRepository>(
    () => CommissionLayerRepositoryImpl(client: dataLocator()),
  );
  dataLocator.registerLazySingleton<TechnicianScheduleRepository>(
    () => TechnicianScheduleRepositoryImpl(api: dataLocator()),
  );
}
