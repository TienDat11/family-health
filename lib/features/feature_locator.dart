import 'package:get_it/get_it.dart';
import 'package:glasses/data/data_locator.dart';
import 'package:glasses/domain/domain_locator.dart';
import 'package:glasses/domain/usecases/order_usecases.dart';
import 'package:glasses/domain/usecases/rating_usecases.dart';
import 'package:glasses/features/common/fh_wallet_bloc/fh_wallet_bloc.dart';
import 'package:glasses/features/common/languages/language_bloc.dart';
import 'package:glasses/features/pages/accumulated_point/bloc/accumulate_point_bloc.dart';
import 'package:glasses/features/pages/cart/bloc/cart_bloc.dart';
import 'package:glasses/features/pages/chat/bloc/chat_bloc.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_management/bloc/collaborator_wallet_commission_management_bloc.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_transaction/bloc/collaborator_wallet_commission_transaction_bloc.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_withdraw/bloc/collaborator_wallet_commission_withdraw_bloc.dart';
import 'package:glasses/features/pages/combo-detail/bloc/combo_detail_bloc.dart';
import 'package:glasses/features/pages/commission-policy/bloc/commission_policy_bloc.dart';
import 'package:glasses/features/pages/complain/bloc/complain_bloc.dart';
import 'package:glasses/features/pages/complain_detail/bloc/complain_detail_bloc.dart';
import 'package:glasses/features/pages/conversation/bloc/conversation_bloc.dart';
import 'package:glasses/features/pages/change-password/bloc/change_password_bloc.dart';
import 'package:glasses/features/pages/favorite/bloc/favorite_bloc.dart';
import 'package:glasses/features/pages/forgot/bloc/forgot_password_bloc.dart';
import 'package:glasses/features/pages/fortune-wheel/bloc/fortune_wheel_bloc.dart';
import 'package:glasses/features/pages/help_center/bloc/help_center_bloc.dart';
import 'package:glasses/features/pages/home/bloc/home_bloc.dart';
import 'package:glasses/features/pages/home_search_result/bloc/home_search_result_bloc.dart';
import 'package:glasses/features/pages/notification/bloc/notification_bloc.dart';
import 'package:glasses/features/pages/order-detail/bloc/order_detail_bloc.dart';
import 'package:glasses/features/pages/orders/bloc/order_bloc.dart';
import 'package:glasses/features/pages/otp/bloc/enter_otp_bloc.dart';
import 'package:glasses/features/pages/payment-address/bloc/payment_address_bloc.dart';
import 'package:glasses/features/pages/payment-done/bloc/payment_success_bloc.dart';
import 'package:glasses/features/pages/payment-method/bloc/payment_method_bloc.dart';
import 'package:glasses/features/pages/payment/bloc/payment_bloc.dart';
import 'package:glasses/features/pages/profile-address/bloc/address_created_bloc.dart';
import 'package:glasses/features/pages/profile-address/edit-bloc/address_edit_bloc.dart';
import 'package:glasses/features/pages/profile-payment/bloc/add_bank_payment_bloc.dart';
import 'package:glasses/features/pages/profile/bloc/profile_bloc.dart';
import 'package:glasses/features/pages/profile_qr_scan/bloc/profile_qr_scan_bloc.dart';
import 'package:glasses/features/pages/reset-password/bloc/reset_password_bloc.dart';
import 'package:glasses/features/pages/review/bloc/review_bloc.dart';
import 'package:glasses/features/pages/service-detail/bloc/service_detail_bloc.dart';
import 'package:glasses/features/pages/service/bloc/service_list_bloc.dart';
import 'package:glasses/features/pages/signin/bloc/signin_bloc.dart';
import 'package:glasses/features/pages/signup/bloc/signup_bloc.dart';
import 'package:glasses/features/pages/splash/bloc/splash_bloc.dart';
import 'package:glasses/features/pages/technician-detail/bloc/technician_detail_bloc.dart';
import 'package:glasses/features/pages/technicians/bloc/technician_list_bloc.dart';
import 'package:glasses/features/pages/transaction/bloc/history_transaction_bloc.dart';
import 'package:glasses/features/pages/usertype/bloc/user_type_bloc.dart';
import 'package:glasses/features/pages/vouchers/bloc/voucher_list_bloc.dart';
import 'package:glasses/features/pages/wallet/bloc/family_wallet_bloc.dart';
import 'package:glasses/features/techpages/complains/bloc/technician_complain_bloc.dart';
import 'package:glasses/features/techpages/realtime/realtime_bloc.dart';
import 'package:glasses/features/techpages/review_details/bloc/technician_review_detail_bloc.dart';
import 'package:glasses/features/techpages/reviews/bloc/technician_review_management_bloc.dart';
import 'package:glasses/features/techpages/service-registration/bloc/service_registration_bloc.dart';
import 'package:glasses/features/techpages/signup/bloc/technician_sign_up_bloc.dart';
import 'package:glasses/features/techpages/statistics/bloc/technician_statistics_bloc.dart';
import 'package:glasses/features/techpages/techhome/bloc/technician_home_bloc.dart';
import 'package:glasses/features/techpages/technician-services/bloc/technician_services_bloc.dart';
import 'package:glasses/features/techpages/techorder/bloc/technician_order_bloc.dart';
import 'package:glasses/features/techpages/techorder_detail/bloc/technician_order_detail_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account/bloc/upgrading_account_bloc.dart';
import 'package:glasses/features/techpages/upgrading_account_history/bloc/upgrading_account_transaction_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/bloc/wait_payment_order_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/detail_bloc/wait_payment_detail_order_bloc.dart';
import 'package:glasses/features/techpages/wait_payment_orders/payment_bloc/wait_payment_bloc.dart';
import 'package:glasses/features/techpages/wallets/cash/bloc/technician_cash_management_bloc.dart';
import 'package:glasses/features/techpages/wallets/cash_transactions/bloc/technician_cash_transaction_bloc.dart';
import 'package:glasses/features/techpages/wallets/commission/bloc/wallet_commission_bloc.dart';
import 'package:glasses/features/techpages/wallets/commission/transaction_bloc/wallet_commission_transaction_bloc.dart';
import 'package:glasses/features/techpages/wallets/commission/withdraw_bloc/wallet_commission_withdraw_bloc.dart';
import 'package:glasses/features/techpages/wallets/customer/bloc/wallet_commission_customer_bloc.dart';
import 'package:glasses/features/techpages/wallets/family/bloc/family_wallet_management_bloc.dart';
import 'package:glasses/features/techpages/wallets/family/transaction_bloc/wallet_family_transaction_bloc.dart';
import 'package:glasses/features/techpages/wallets/technician/bloc/wallet_commission_technician_bloc.dart';
import 'package:glasses/features/techpages/wallets/transactions/bloc/technician_history_transaction_bloc.dart';
import 'package:glasses/features/widgets/dialogs/cart_service_item_edit_bloc.dart';
import 'package:glasses/features/widgets/dialogs/dialogs.dart';
import 'package:glasses/features/widgets/dialogs/payment_voucher_dialog_bloc.dart';
import 'package:glasses/features/techpages/notification/bloc/technician_notification_bloc.dart';
import 'package:glasses/features/shared/services/notification_service.dart';
import 'package:glasses/features/pages/qr_scan/bloc/qr_scan_bloc.dart';
import 'package:glasses/features/techpages/complain_details/bloc/technician_complain_detail_bloc.dart';

final featureLocator = GetIt.instance;

void setupFeatureLocator() {
  // home_bloc
  featureLocator.registerCachedFactory<HomeBloc>(
    () => HomeBloc(
      fetchAllBanners: domainLocator(),
      fetchProfile: domainLocator(),
      fetchPackages: domainLocator(),
      fetchCombos: domainLocator(),
      fetchTechniciansWithDistance: domainLocator(),
      fetchReferralCode: domainLocator(),
      storageRepository: dataLocator(),
      statelessCheckFavouritePackageUseCase: domainLocator(),
      statelessCheckFavouriteTechnicianUseCase: domainLocator(),
      getDefaultAddress: domainLocator(),
      fetchFavouriteTechnicianUseCase: domainLocator(),
      fetchFavouriteUserUseCase: domainLocator(),
      forwardGeocodeAddress: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianDetailBloc>(() {
    return TechnicianDetailBloc(
      fetchTechnician: domainLocator(),
      technicianFavouriteSave: domainLocator(),
      checkFavouriteTechnician: domainLocator(),
      favouriteUpdateUseCase: domainLocator(),
      forwardGeocodeAddress: domainLocator(),
      fetchTechniciansWithDistance: domainLocator(),
      fetchPaymentAddresses: domainLocator(),
    );
  });

  featureLocator.registerCachedFactory<TechnicianHomeBloc>(
    () => TechnicianHomeBloc(
      fetchOrdersPaged: domainLocator(),
      fetchProfile: domainLocator(),
      fetchReferralCode: domainLocator(),
      toggleReceiveTour: domainLocator(),
      storage: dataLocator(),
      updateLocation: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WalletCommissionBloc>(
    () => WalletCommissionBloc(
      fetchReferralCode: domainLocator(),
      fetchAccumulateCommissionStatistic: domainLocator(),
      localStorage: domainLocator(),
      fetchCommissions: domainLocator(),
      fetchCommissions_2: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WalletCommissionCustomerBloc>(
    () => WalletCommissionCustomerBloc(
      fetchAccumulateHistories: domainLocator(),
      localStorage: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WalletCommissionTechnicianBloc>(
    () => WalletCommissionTechnicianBloc(
      fetchAccumulateHistories: domainLocator(),
      localStorage: domainLocator(),
    ),
  );

  featureLocator.registerFactory<CollaboratorWalletCommissionManagementBloc>(
    () => CollaboratorWalletCommissionManagementBloc(
      fetchReferralCode: domainLocator(),
      fetchAccumulateCommissionStatistic: domainLocator(),
      localStorage: domainLocator(),
      fetchCommissions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<SplashBloc>(
    () => SplashBloc(
      localStorage: dataLocator(),
      fetchProfile: dataLocator(),
      fetchRefreshToken: domainLocator(),
    ),
  );

  featureLocator.registerFactory<SignInBloc>(
    () => SignInBloc(
      loginUseCase: domainLocator(),
      fetchProfile: domainLocator(),
      fetchFcmToken: domainLocator(),
    ),
  );

  featureLocator.registerFactory<UserTypeBloc>(
    () => UserTypeBloc(),
  );

  featureLocator.registerFactory<EnterOtpBloc>(
    () => EnterOtpBloc(
      checkOtpUseCase: domainLocator(),
      resendOtpUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ForgotPasswordBloc>(
    () => ForgotPasswordBloc(
      forgotPassUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<SignUpBloc>(
    () => SignUpBloc(registerUseCase: domainLocator()),
  );

  featureLocator.registerFactory<ResetPasswordBloc>(
    () => ResetPasswordBloc(
      resetPasswordUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ServiceListBloc>(
    () => ServiceListBloc(
      fetchPackages: domainLocator(),
      fetchCombos: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ServiceDetailBloc>(
    () => ServiceDetailBloc(
        fetchPackage: domainLocator(),
        getRatingCountByStar: domainLocator(),
        orderFavouriteSave: domainLocator(),
        checkFavouritePackage: domainLocator(),
        getPromotions: domainLocator(),
        favouriteUpdateUseCase: domainLocator(),
        fetchPaymentAddresses: domainLocator()),
  );

  featureLocator.registerFactory<ComboDetailBloc>(
    () => ComboDetailBloc(
      fetchCombo: domainLocator(),
      getRatingCountByStar: domainLocator(),
      monthComboFavouriteSave: domainLocator(),
      checkFavouritePackage: domainLocator(),
      favouriteUpdateUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ReviewBloc>(
    () => ReviewBloc(
      fetchOrderDetail: domainLocator<FetchOrderDetailUseCase>(),
      ratingUseCase: domainLocator<RatingUseCase>(),
    ),
  );

  featureLocator.registerCachedFactory<ChatBloc>(
    () => ChatBloc(
      fetchChatListUseCase: domainLocator(),
      deleteConversationUseCase: domainLocator(),
      searchConversationUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ConversationBloc>(
    () => ConversationBloc(
      sendMessageUseCase: domainLocator(),
      fetchConversationUseCase: domainLocator(),
    ),
  );

  featureLocator.registerCachedFactory<ProfileBloc>(
    () => ProfileBloc(
      fetchProfile: domainLocator(),
      fetchQRCode: domainLocator(),
      downloadQRCode: domainLocator(),
      storageRepository: dataLocator(),
      updateProfileAvatar: domainLocator(),
      deleteProfile: domainLocator(),
      fettchChangeProfile: domainLocator(),
      clearDeviceId: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ChangePasswordBloc>(
    () => ChangePasswordBloc(changePasswordUseCase: domainLocator()),
  );

  featureLocator.registerLazySingleton<CartBloc>(
    () => CartBloc(
      addToCart: domainLocator(),
      cartUseCase: domainLocator(),
      updateCart: domainLocator(),
      deleteFromCart: domainLocator(),
      deleteItemFromCart: domainLocator(),
      clearCartBeforeDate: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianSignUpBloc>(
    () => TechnicianSignUpBloc(
      registerUseCase: domainLocator(),
      uploadPhotosUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<PaymentAddressBloc>(
    () => PaymentAddressBloc(fetchAddresses: domainLocator()),
  );

  featureLocator.registerFactory<AddressCreatedBloc>(
    () => AddressCreatedBloc(
      createAddress: domainLocator(),
      getDefaultAddress: domainLocator(),
      updateAddress: domainLocator(),
      forwardGeocode: domainLocator(),
      fetchPaymentAddresses: domainLocator(),
    ),
  );

  featureLocator.registerFactory<AddressBloc>(
    () => AddressBloc(repository: dataLocator()),
  );

  featureLocator.registerFactory<OrderBloc>(
    () => OrderBloc(
      fetchOrders: domainLocator(),
      cancelOrder: domainLocator(),
      getOrderComplains: domainLocator(),
      validateCombo: domainLocator(),
    ),
  );

  featureLocator.registerCachedFactory<TechnicianOrderBloc>(
    () => TechnicianOrderBloc(
      storage: dataLocator(),
      updateOrder: domainLocator(),
      fetchOrdersPaged: domainLocator(),
      cancelOrder: domainLocator(),
      confirmOrder: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianOrderDetailBloc>(
    () => TechnicianOrderDetailBloc(
      storage: dataLocator(),
      cancelOrder: domainLocator(),
      updateOrder: domainLocator(),
      fetchOrder: domainLocator(),
      fetchTechnicianOrder: domainLocator(),
    ),
  );

  featureLocator.registerFactory<OrderDetailBloc>(
    () => OrderDetailBloc(
      fetchOrderDetail: domainLocator(),
      fetchTechniciansWithDistance: domainLocator(),
      fetchPackageDetail: domainLocator(),
      updateAddress: domainLocator(),
      forwardGeocodeAddress: domainLocator(),
    ),
  );

  featureLocator.registerFactory<VoucherListBloc>(
    () => VoucherListBloc(
      fetchVouchers: domainLocator(),
      fetchReferralCode: domainLocator(),
      localStorage: domainLocator(),
      fetchVouchersByPoint: domainLocator(),
      fetchVoucherDetails: domainLocator(),
      redeemVoucherUseCase: domainLocator(),
    ),
  );

  featureLocator.registerLazySingleton<PaymentVoucherDialogBloc>(
    () => PaymentVoucherDialogBloc(
      fetchVouchers: domainLocator(),
    ),
  );

  // featureLocator.registerLazySingleton<VoucherDetailsBloc>(
  //   () => VoucherDetailsBloc(
  //     fetchVoucherDetail: domainLocator(),
  //   ),
  // );

  featureLocator.registerFactory<PaymentBloc>(() {
    return PaymentBloc(
      getDefaultAddress: domainLocator(),
      fetchCart: domainLocator(),
      postCheckout: domainLocator(),
      localStorage: dataLocator(),
      deleteItemFromCart: dataLocator(),
      deleteComboFromCart: dataLocator(),
      confirmPayment: dataLocator(),
      fetchPaymentDetails: dataLocator(),
      getLuckyWheelItems: domainLocator(),
      getLuckyNumberUseCase: domainLocator(),
      fetchPackageItem: domainLocator(),
      forwardGeocodeAddress: domainLocator(),
      postCheckoutMonthCombo: domainLocator(),
    );
  });

  // technicians
  featureLocator.registerFactory<ServiceRegistrationBloc>(
    () => ServiceRegistrationBloc(
      fetchRegistrationServices: domainLocator(),
      postServiceRegistrationUseCase: domainLocator(),
    ),
  );

  // dialog
  featureLocator.registerLazySingleton<CartServiceItemEditBloc>(
    () => CartServiceItemEditBloc(
      fetchPackageService: domainLocator(),
      fetchTechnicians: domainLocator(),
      forwardGeocodeAddress: domainLocator(),
      fetchPaymentAddresses: domainLocator(),
      checkTechAvailability: domainLocator(),
    ),
  );

  featureLocator.registerLazySingleton<AccumulatePointBloc>(() {
    return AccumulatePointBloc(
      fetchReferralCode: domainLocator(),
      localStorage: dataLocator(),
      addReferralCode: domainLocator(),
    );
  });

  featureLocator.registerCachedFactory<LanguageBloc>(() {
    return LanguageBloc(
      storage: dataLocator(),
    );
  });

  featureLocator.registerFactory<PaymentMethodBloc>(() {
    return PaymentMethodBloc();
  });

  // ExpertiseTechnicianListBloc
  featureLocator.registerFactory<ExpertiseTechnicianListBloc>(
    () => ExpertiseTechnicianListBloc(
      fetchExpertiseTechnicians: domainLocator(),
      fetchFavouriteTechnicianUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<ComplainBloc>(() {
    return ComplainBloc(
      storage: dataLocator(),
      createComplain: domainLocator(),
    );
  });

  featureLocator.registerFactory<ComplainDetailBloc>(
      () => ComplainDetailBloc(getDetailComplainUseCase: domainLocator()));

  featureLocator.registerFactory<TechnicianReviewManagementBloc>(
    () => TechnicianReviewManagementBloc(
      ratingListUsecase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianReviewDetailBloc>(() {
    return TechnicianReviewDetailBloc(
        fetchRatingDetailUseCase: dataLocator(),
        submitFeedBackUseCase: dataLocator());
  });

  featureLocator.registerFactory<TechnicianComplainBloc>(
    () => TechnicianComplainBloc(
      getTechnicianComplainsUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianComplainDetailBloc>(() =>
      TechnicianComplainDetailBloc(getDetailComplainUseCase: domainLocator()));

  featureLocator.registerCachedFactory<FamilyWalletBloc>(
    () => FamilyWalletBloc(
      storage: dataLocator(),
      fetchProfile: domainLocator(),
      fetchUserBanks: domainLocator(),
      manipulateWithWallet: domainLocator(),
    ),
  );

  featureLocator.registerFactory<HistoryTransactionBloc>(
    () => HistoryTransactionBloc(
      fetchHistoryTransactions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianHistoryTransactionBloc>(
    () => TechnicianHistoryTransactionBloc(
      fetchHistoryTransactions: domainLocator(),
    ),
  );

  featureLocator.registerCachedFactory<FamilyWalletManagementBloc>(
    () => FamilyWalletManagementBloc(
      storage: dataLocator(),
      fetchProfile: domainLocator(),
      fetchUserBanks: domainLocator(),
      manipulateWithWallet: domainLocator(),
      fetchFhWalletStatistic: domainLocator(),
    ),
  );

  featureLocator.registerFactory<AddBankPaymentBloc>(
    () => AddBankPaymentBloc(
      createUserBank: domainLocator(),
    ),
  );

  featureLocator.registerFactory<AddressEditBloc>(
    () => AddressEditBloc(
      updateAddress: domainLocator(),
      fetchAddressById: domainLocator(),
      forwardGeocode: domainLocator(),
      fetchPaymentAddresses: domainLocator(),
      getDefaultAddress: domainLocator()
    ),
  );
  featureLocator.registerFactory<TechnicianStatisticsBloc>(
    () => TechnicianStatisticsBloc(
      dailyStatisticsUseCase: dataLocator(),
      localStorage: dataLocator(),
      countUserStatisticsUsecase: dataLocator(),
      countClientUsecase: dataLocator(),
      orderStatisticsUseCase: dataLocator(),
      countryStatisticsUseCase: dataLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianCashManagementBloc>(
    () => TechnicianCashManagementBloc(
      storage: dataLocator(),
      fetchUserBanks: domainLocator(),
      fetchTransactionStatistics: domainLocator(),
    ),
  );

  featureLocator.registerCachedFactory<WaitPaymentOrderBloc>(
    () => WaitPaymentOrderBloc(
      fetchOrders: domainLocator(),
      storage: dataLocator(),
    ),
  );

  featureLocator.registerCachedFactory<TechnicianCashTransactionBloc>(
    () => TechnicianCashTransactionBloc(
      fetchTransactions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WaitPaymentDetailOrderBloc>(
    () => WaitPaymentDetailOrderBloc(
      fetchOrder: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WaitPaymentBloc>(
    () => WaitPaymentBloc(
      createCashTransactions: domainLocator(),
    ),
  );

  featureLocator.registerLazySingleton<FhWalletBloc>(
    () => FhWalletBloc(),
  );

  featureLocator.registerFactory<WalletCommissionTransactionBloc>(
    () => WalletCommissionTransactionBloc(
      fetchTransactions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WalletFamilyTransactionBloc>(
    () => WalletFamilyTransactionBloc(
      fetchTransactions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<WalletCommissionWithdrawBloc>(
    () => WalletCommissionWithdrawBloc(
      fetchUserBanks: domainLocator(),
      manipulateWithWallet: domainLocator(),
      storage: dataLocator(),
    ),
  );

  featureLocator.registerFactory<ProfileQrScanBloc>(
    () => ProfileQrScanBloc(
      fetchUserByQR: domainLocator(),
    ),
  );

  featureLocator.registerFactory<HelpCenterBloc>(
    () => HelpCenterBloc(
      faqUsecases: domainLocator(),
      faqCategoryUsecases: domainLocator(),
    ),
  );

  featureLocator.registerFactory<NotificationBloc>(
    () => NotificationBloc(
      fetchNotificationUsecases: domainLocator(),
      unReadNotificationUseCase: domainLocator(),
      markAllNotificationsReadUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<TechnicianNotificationBloc>(
    () => TechnicianNotificationBloc(
      fetchTechnicianNotificationUsecases: domainLocator(),
      markAllNotificationsReadUseCase: domainLocator(),
      unReadNotificationUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<CommissionPolicyBloc>(
    () => CommissionPolicyBloc(
      faqCommissionPolicyUsecases: domainLocator(),
    ),
  );

  // Register NotificationService
  featureLocator.registerLazySingleton(() => UnifiedNotificationService());

  featureLocator.registerFactory<FavoriteBloc>(() {
    return FavoriteBloc(
      fetchFavouriteUserUseCase: domainLocator(),
      fetchFavouriteTechnicianUseCase: domainLocator(),
      fetchFavouriteComboUseCase: domainLocator(),
    );
  });

  featureLocator.registerFactory<QrScanBloc>(
    () => QrScanBloc(
      getUserProfileByQRCodeUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<CollaboratorWalletCommissionTransactionBloc>(
    () => CollaboratorWalletCommissionTransactionBloc(
      fetchTransactions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<CollaboratorWalletCommissionWithdrawBloc>(
    () => CollaboratorWalletCommissionWithdrawBloc(
      fetchUserBanks: domainLocator(),
      manipulateWithWallet: domainLocator(),
      storage: dataLocator(),
    ),
  );

  featureLocator.registerFactory<UpgradingAccountBloc>(
    () => UpgradingAccountBloc(
      fetchMonthlyAccountPackages: domainLocator(),
      fetchYearlyAccountPackages: domainLocator(),
      upgradeAccountPackageUseCase: domainLocator(),
    ),
  );

  featureLocator.registerFactory<UpgradingAccountTransactionBloc>(
    () => UpgradingAccountTransactionBloc(
      fetchUpgradeAccountTransactions: domainLocator(),
    ),
  );

  featureLocator.registerFactory<HomeSearchResultBloc>(
    () => HomeSearchResultBloc(
      fetchCombos: domainLocator(),
    ),
  );

  featureLocator.registerFactory<PaymentSuccessBloc>(
    () => PaymentSuccessBloc(
      fetchOrderDetail: domainLocator(),
    ),
  );

  featureLocator.registerFactory<FortuneWheelBloc>(
    () => FortuneWheelBloc(
      fetchUserLuckyNumbers: domainLocator(),
      fetchFaq: domainLocator(),
    ),
  );

  featureLocator.registerFactory<RealtimeBloc>(
    () => RealtimeBloc(),
  );

  featureLocator.registerFactory<TechnicianServicesBloc>(
    () => TechnicianServicesBloc(
      fetchTechnician: domainLocator(),
      fetchRegistrationServices: domainLocator(),
      updateServiceRegistrationUseCase: domainLocator(),
      removeServiceRegistrationUseCase: domainLocator(),
    ),
  );
}
