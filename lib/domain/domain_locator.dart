import 'package:get_it/get_it.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/usecases/accumulate_usecases.dart';
import 'package:glasses/domain/usecases/address_usecases.dart';
import 'package:glasses/domain/usecases/auth_usecases.dart';
import 'package:glasses/domain/usecases/bank_usecases.dart';
import 'package:glasses/domain/usecases/banner_usecases.dart';
import 'package:glasses/domain/usecases/cart_usecases.dart';
import 'package:glasses/domain/usecases/commission_usecases.dart';
import 'package:glasses/domain/usecases/complain_usecases.dart';
import 'package:glasses/domain/usecases/confirm_payment_users_usecases.dart';
import 'package:glasses/domain/usecases/expertise_technician_usecases.dart';
import 'package:glasses/domain/usecases/faq_category_usecases.dart';
import 'package:glasses/domain/usecases/faq_commission_policy_usecases.dart';
import 'package:glasses/domain/usecases/faq_usecases.dart';
import 'package:glasses/domain/usecases/favourites_data_usecases.dart';
import 'package:glasses/domain/usecases/fetch_notification_usecases.dart';
import 'package:glasses/domain/usecases/fetch_voucher_details_usecases.dart';
import 'package:glasses/domain/usecases/get_commission_layers_usecase.dart';
import 'package:glasses/domain/usecases/get_fcm_token_usecases.dart';
import 'package:glasses/domain/usecases/get_lucky_number_usecases.dart';
import 'package:glasses/domain/usecases/get_lucky_wheel_items_usecases.dart';
import 'package:glasses/domain/usecases/order_favourite_save_usecase.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/payment_details_confirm_usecases.dart';
import 'package:glasses/domain/usecases/payment_usecases.dart';
import 'package:glasses/domain/usecases/profile_usecases.dart';
import 'package:glasses/domain/usecases/rating_list_usecase.dart';
import 'package:glasses/domain/usecases/rating_usecases.dart';
import 'package:glasses/domain/usecases/service_combo_detail_rating_count_usecase.dart';
import 'package:glasses/domain/usecases/service_usecases.dart';
import 'package:glasses/domain/usecases/chat_usecase.dart';
import 'package:glasses/domain/usecases/submit_feed_back_technician_usecases.dart';
import 'package:glasses/domain/usecases/technician_toggle_receive_tour_usecase.dart';
import 'package:glasses/domain/usecases/transaction_usecases.dart';
import 'package:glasses/domain/usecases/technician_daily_statistics_response_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_client_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_count_work_hour_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_country_usecases.dart';
import 'package:glasses/domain/usecases/technician_statistics_order_usecases.dart';
import 'package:glasses/domain/usecases/update_location_technician_usecase.dart';
import 'package:glasses/domain/usecases/upgrade_account_usecases.dart';
import 'package:glasses/domain/usecases/voucher_usecases.dart';
import 'package:glasses/domain/usecases/technician_complain_usecases.dart';
import 'package:glasses/domain/usecases/get_promotion_usecases.dart';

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

  domainLocator.registerLazySingleton<ProfileQRCodeGetUseCase>(
    () => ProfileQRCodeGetUseCase(repository: dataLocator()),
  );

  domainLocator.registerLazySingleton<ProfileQRCodeDownloadUseCase>(
    () => ProfileQRCodeDownloadUseCase(repository: dataLocator()),
  );

  domainLocator.registerLazySingleton<ChangeProfileUseCase>(() {
    return ChangeProfileUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ChangeUserAvatarUseCase>(() {
    return ChangeUserAvatarUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<DeleteUserUseCase>(
    () => DeleteUserUseCase(repository: dataLocator()),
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

  domainLocator.registerFactory<UploadTechnicianPhotosUseCase>(() {
    return UploadTechnicianPhotosUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<RegisterTechnicianUseCase>(() {
    return RegisterTechnicianUseCase(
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

  domainLocator.registerFactory<ResendOtpUseCase>(() {
    return ResendOtpUseCase(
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

  domainLocator.registerFactory<GetUserProfileByQRCodeUseCase>(() {
    return GetUserProfileByQRCodeUseCase(
      repository: dataLocator(),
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

  domainLocator.registerLazySingleton<FetchServiceRegistrationUseCase>(() {
    return FetchServiceRegistrationUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<PostServiceRegistrationUseCase>(() {
    return PostServiceRegistrationUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<UpdateServiceRegistrationUseCase>(() {
    return UpdateServiceRegistrationUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<RemoveServiceRegistrationUseCase>(() {
    return RemoveServiceRegistrationUseCase(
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
  domainLocator.registerFactory<InitialCartUseCase>(() {
    return InitialCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchCartUseCase>(() {
    return FetchCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchPaymentEntitiesUseCase>(() {
    return FetchPaymentEntitiesUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<AddToCartUseCase>(() {
    return AddToCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<UpdateCartUseCase>(() {
    return UpdateCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<DeleteFromCartUseCase>(() {
    return DeleteFromCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<DeleteItemFromCartUseCase>(() {
    return DeleteItemFromCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<DeleteComboFromCartUseCase>(() {
    return DeleteComboFromCartUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ClearCartBeforeDateUseCase>(() {
    return ClearCartBeforeDateUseCase(
      repository: dataLocator(),
    );
  });

  // technicians
  domainLocator.registerLazySingleton<GetTechnicianListUseCase>(() {
    return GetTechnicianListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerLazySingleton<GetTechnicianListWithDistanceUseCase>(() {
    return GetTechnicianListWithDistanceUseCase(repository: dataLocator());
  });

  domainLocator.registerFactory<FetchTechnicianUseCase>(() {
    return FetchTechnicianUseCase(repository: dataLocator());
  });

  // addresses
  domainLocator.registerFactory<FetchPaymentAddressUseCase>(() {
    return FetchPaymentAddressUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchDefaultAddressUseCase>(() {
    return FetchDefaultAddressUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<GetDefaultAddressUseCase>(() {
    return GetDefaultAddressUseCase(
      fetchDefaultAddress: domainLocator(),
    );
  });
  domainLocator.registerFactory<GetLocationAddressUseCase>(() {
    return GetLocationAddressUseCase(
      locationServices: dataLocator(),
    );
  });
  domainLocator.registerFactory<FetchAddressByIdUseCase>(() {
    return FetchAddressByIdUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<UpdateAddressUseCase>(() {
    return UpdateAddressUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<CreateAddressUseCase>(() {
    return CreateAddressUseCase(
      repository: dataLocator(),
    );
  });

  // orders
  domainLocator.registerFactory<FetchOrderListUseCase>(() {
    return FetchOrderListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ConfirmTechnicianOrderUseCase>(() {
    return ConfirmTechnicianOrderUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<UpdateTechnicianOrderUseCase>(() {
    return UpdateTechnicianOrderUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<CancelTechnicianOrderUseCase>(() {
    return CancelTechnicianOrderUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<CancelOrderUseCase>(() {
    return CancelOrderUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<GetWaitPaymentTechnicianOrderUseCase>(() {
    return GetWaitPaymentTechnicianOrderUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchTechnicianOrderDetailUseCase>(() {
    return FetchTechnicianOrderDetailUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchTechnicianOrderListUseCase>(() {
    return FetchTechnicianOrderListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchOrderDetailUseCase>(() {
    return FetchOrderDetailUseCase(
      repository: dataLocator(),
    );
  });


  domainLocator.registerFactory<PostCheckoutUseCase>(() {
    return PostCheckoutUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ValidateOrderComboUseCase>(() {
    return ValidateOrderComboUseCase(repository: dataLocator());
  });

  // vouchers
  domainLocator.registerFactory<FetchVoucherListUseCase>(() {
    return FetchVoucherListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchVoucherByPointUseCase>(() {
    return FetchVoucherByPointUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<RedeemVoucherUseCase>(() {
    return RedeemVoucherUseCase(
      repository: dataLocator(),
    );
  });

  // accumulate
  domainLocator.registerFactory<GetReferralCodeUseCase>(() {
    return GetReferralCodeUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<GetAccumulateCommissionStatisticUseCase>(() {
    return GetAccumulateCommissionStatisticUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<GetAccumulateHistoryUseCase>(() {
    return GetAccumulateHistoryUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<AddReferralCodeUseCase>(() {
    return AddReferralCodeUseCase(
      repository: dataLocator(),
      storage: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchExpertiseTechnicianListUseCase>(() {
    return FetchExpertiseTechnicianListUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<RatingUseCase>(() {
    return RatingUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ServiceComboDetailRatingCountUseCase>(() {
    return ServiceComboDetailRatingCountUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<RatingListUsecase>(() {
    return RatingListUsecase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchRatingDetailUseCase>(() {
    return FetchRatingDetailUseCase(repository: dataLocator());
  });

  domainLocator.registerFactory<SubmitFeedBackTechnicianUsecases>(() {
    return SubmitFeedBackTechnicianUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FetchVoucherDetailsUsecases>(() {
    return FetchVoucherDetailsUsecases(repository: dataLocator());
  });

  domainLocator.registerFactory<CreateComplainUseCase>(() {
    return CreateComplainUseCase(
      repository: dataLocator(),
    );
  });
  domainLocator.registerFactory<GetOrderComplainsUseCase>(() {
    return GetOrderComplainsUseCase(
      repository: dataLocator(),
    );
  });
  domainLocator.registerFactory<TechnicianDailyStatisticsResponseUsecases>(() {
    return TechnicianDailyStatisticsResponseUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<GetUserBanksUseCase>(() {
    return GetUserBanksUseCase(
      repository: dataLocator(),
    );
  });
  domainLocator.registerFactory<TechnicianStatisticsCountWorkHourUsecases>(() {
    return TechnicianStatisticsCountWorkHourUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<CreateUserBankUseCase>(() {
    return CreateUserBankUseCase(
      repository: dataLocator(),
    );
  });
  domainLocator.registerFactory<TechnicianStatisticsCountClientUsecases>(() {
    return TechnicianStatisticsCountClientUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<GetHistoryTransactionsUseCase>(() {
    return GetHistoryTransactionsUseCase(
      repository: dataLocator(),
    );
  });
  domainLocator.registerFactory<TechnicianStatisticsOrderUsecases>(() {
    return TechnicianStatisticsOrderUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<TransactionManipulateWithWalletUseCase>(() {
    return TransactionManipulateWithWalletUseCase(
      repository: dataLocator(),
    );
  });
  domainLocator.registerFactory<TechnicianStatisticsCountryUsecases>(() {
    return TechnicianStatisticsCountryUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<PostCashTransactionsUseCase>(() {
    return PostCashTransactionsUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<ConfirmPaymentUsersUsecases>(() {
    return ConfirmPaymentUsersUsecases(
      repository: dataLocator(),
    );
  });

  /// statistics
  domainLocator.registerFactory<TechnicianStatisticsTransactionUseCases>(() {
    return TechnicianStatisticsTransactionUseCases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<PaymentDetailsConfirmUsecases>(() {
    return PaymentDetailsConfirmUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FaqUsecases>(() {
    return FaqUsecases(
      repository: dataLocator(),
    );
  });
  domainLocator.registerCachedFactory<GetFcmTokenUsecases>(() {
    return GetFcmTokenUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerCachedFactory<FetchNotificationUsecases>(() {
    return FetchNotificationUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerCachedFactory<FetchTechnicianNotificationUsecases>(() {
    return FetchTechnicianNotificationUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerCachedFactory<MarkAllNotificationsReadUseCase>(() {
    return MarkAllNotificationsReadUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<FaqCategoryUsecases>(() {
    return FaqCategoryUsecases(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<LuckyNumberFAQUseCase>(() {
    return LuckyNumberFAQUseCase(
      repository: dataLocator(),
    );
  });

  domainLocator.registerFactory<OrderFavouriteSaveUsecase>(() {
    return OrderFavouriteSaveUsecase(
        repository: dataLocator(), storage: dataLocator());
  });

  domainLocator.registerLazySingleton<CheckFavouritePackageUseCase>(
    () => CheckFavouritePackageUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );

  domainLocator.registerLazySingleton<FetchFavouriteUserUseCase>(
    () => FetchFavouriteUserUseCase(
        repository: domainLocator(), storage: domainLocator()),
  );

  domainLocator.registerLazySingleton<TechnicianFavouriteSaveUsecase>(
      () => TechnicianFavouriteSaveUsecase(
            repository: domainLocator(),
            storage: domainLocator(),
          ));
  domainLocator.registerLazySingleton<MonthComboFavouriteSaveUsecase>(
      () => MonthComboFavouriteSaveUsecase(
            repository: domainLocator(),
            storage: domainLocator(),
          ));
  domainLocator.registerLazySingleton<CheckFavouriteComboUseCase>(
    () => CheckFavouriteComboUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );
  domainLocator.registerLazySingleton<CheckFavouriteTechnicianUseCase>(
    () => CheckFavouriteTechnicianUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );
  domainLocator.registerLazySingleton<FetchFavouriteTechnicianUseCase>(
    () => FetchFavouriteTechnicianUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );

  domainLocator.registerLazySingleton<FetchFavouriteComboUseCase>(
    () => FetchFavouriteComboUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );

  domainLocator.registerLazySingleton<StatelessCheckFavouritePackageUseCase>(
    () => StatelessCheckFavouritePackageUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );

  domainLocator.registerLazySingleton<StatelessCheckFavouriteTechnicianUseCase>(
    () => StatelessCheckFavouriteTechnicianUseCase(
      repository: domainLocator(),
      storage: domainLocator(),
    ),
  );

  domainLocator.registerLazySingleton<GetTechnicianComplainsUseCase>(() {
    return GetTechnicianComplainsUseCase(repository: dataLocator());
  });
  domainLocator.registerLazySingleton<GetLuckyWheelItemsUseCase>(() {
    return GetLuckyWheelItemsUseCase(repository: dataLocator());
  });
  domainLocator.registerLazySingleton<GetLuckyNumberUseCase>(() {
    return GetLuckyNumberUseCase(repository: dataLocator());
  });

  domainLocator.registerFactory<GetUserLuckyNumberUseCase>(() {
    return GetUserLuckyNumberUseCase(repository: dataLocator());
  });

  domainLocator.registerLazySingleton<GetPromotionsUseCase>(() {
    return GetPromotionsUseCase(repository: dataLocator());
  });
  domainLocator.registerFactory<GetDetailComplainUseCase>(() {
    return GetDetailComplainUseCase(repository: dataLocator());
  });

  /// upgrade-account
  domainLocator.registerFactory<FetchYearlyAccountPackages>(() {
    return FetchYearlyAccountPackages(repository: dataLocator());
  });

  domainLocator.registerFactory<FetchMonthlyAccountPackages>(() {
    return FetchMonthlyAccountPackages(repository: dataLocator());
  });

  domainLocator.registerFactory<UpgradeAccountPackageUseCase>(() {
    return UpgradeAccountPackageUseCase(repository: dataLocator());
  });

  domainLocator.registerFactory<FetchUpgradeAccountTransactionsUseCase>(() {
    return FetchUpgradeAccountTransactionsUseCase(repository: dataLocator());
  });

  domainLocator.registerFactory<FaqCommissionPolicyUsecases>(() {
    return FaqCommissionPolicyUsecases(repository: dataLocator());
  });
  domainLocator.registerLazySingleton<TechnicianToggleReceiveTourUseCase>(
    () => TechnicianToggleReceiveTourUseCase(repository: dataLocator()),
  );
  domainLocator.registerLazySingleton<GetCommissionsUseCase>(
    () => GetCommissionsUseCase(repository: dataLocator()),
  );

  domainLocator.registerLazySingleton<UpdateLocationTechnicianUseCase>(
    () => UpdateLocationTechnicianUseCase(repository: dataLocator()),
  );

  domainLocator.registerLazySingleton<FavouriteUpdateUseCase>(
    () => FavouriteUpdateUseCase(
        repository: dataLocator(), storage: dataLocator()),
  );

  domainLocator.registerLazySingleton<UnReadNotificationUseCase>(
    () => UnReadNotificationUseCase(repository: dataLocator()),
  );

  domainLocator.registerLazySingleton<ForwardGeocodeAddressUseCase>(
    () => ForwardGeocodeAddressUseCase(),
  );
  domainLocator.registerLazySingleton<GetCommissionLayersUseCase>(
    () => GetCommissionLayersUseCase(repository: dataLocator()),
  );
  domainLocator.registerLazySingleton<CheckTechnicianAvailabilityUseCase>(
    () => CheckTechnicianAvailabilityUseCase(repo: dataLocator()),
  );
  domainLocator.registerLazySingleton<ClearDeviceIdUseCase>(
    () => ClearDeviceIdUseCase(repository: dataLocator()),
  );

  domainLocator.registerLazySingleton<FetchTechnicianOrdersPagedUseCase>(
    () => FetchTechnicianOrdersPagedUseCase(repository: dataLocator()),
  );
  domainLocator.registerLazySingleton<FindTechnicianOrderByOrderIdUseCase>(
    () => FindTechnicianOrderByOrderIdUseCase(repository: dataLocator()),
  );
  domainLocator.registerLazySingleton<PostCheckoutMonthComboUseCase>(
    () => PostCheckoutMonthComboUseCase(repository: dataLocator()),
  );
}
