import 'package:auto_route/auto_route.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/techpages/complains/technician_complain_management_screen.dart';
import 'package:glasses/features/techpages/review_details/technician_review_detail_screen.dart';
import 'package:glasses/features/techpages/reviews/technician_review_management_screen.dart';
import 'package:glasses/features/techpages/statistics/technician_statistics_screen.dart';
import 'package:glasses/features/techpages/wait_payment_orders/wait_payment_order_list_screen.dart';
import 'package:glasses/features/techpages/wallets/commission/wallet_commission_transaction_screen.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_management/collaborator_wallet_commission_management_screen.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_transaction/collaborator_wallet_commission_transaction_screen.dart';
import 'package:glasses/features/pages/collaborator_wallet_commission_withdraw/collaborator_wallet_commission_withdraw_screen.dart';
import 'package:glasses/features/pages/complain_detail/complain_detail_screen.dart';

@AutoRouterConfig(replaceInRouteName: "Screen|Page,Route")
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const MaterialRouteType();

  @override
  List<AutoRoute> get routes {
    return [
      AutoRoute(page: SplashRoute.page, path: '/'),
      AutoRoute(page: SignInRoute.page, path: '/sign-in'),
      AutoRoute(page: UserTypeRoute.page, path: '/user-type'),
      AutoRoute(page: SignUpRoute.page, path: '/sign-up'),
      AutoRoute(page: TechnicianSignUpRoute.page, path: '/technician-sign-up'),
      AutoRoute(page: EnterOTPRoute.page, path: '/otp'),
      AutoRoute(page: SucceedOtpRoute.page, path: '/otp-succeed'),
      AutoRoute(page: ForgotPasswordRoute.page, path: '/forgot-password'),
      AutoRoute(page: ResetPasswordRoute.page, path: '/reset-password'),
      AutoRoute(page: CartRoute.page, path: '/cart'),
      AutoRoute(page: OrderDetailRoute.page, path: '/order-detail'),
      AutoRoute(page: PaymentRoute.page, path: '/payment'),
      AutoRoute(page: PayForOrderRoute.page, path: '/pay-for-order'),
      AutoRoute(page: PaymentMethodRoute.page, path: '/payment-method'),
      AutoRoute(page: PaymentSuccessRoute.page, path: '/payment-success'),
      AutoRoute(page: ProfileSettingsRoute.page, path: '/profile-settings'),
      AutoRoute(page: ProfileEditRoute.page, path: '/profile-edit-info'),
      AutoRoute(
        page: ProfileChangePasswordRoute.page,
        path: '/profile-change-password',
      ),
      AutoRoute(
        page: PaymentDepositSuccessRoute.page,
        path: '/payment-deposit-success',
      ),
      AutoRoute(page: ProfileAddressRoute.page, path: '/profile-addresses'),
      AutoRoute(
        page: ProfileAddAddressRoute.page,
        path: '/profile-add-address',
      ),
      AutoRoute(
        page: ProfileEditAddressRoute.page,
        path: '/profile-edit-address',
      ),
      AutoRoute(
        page: ProfileQrCodeRoute.page,
        path: '/profile-qr',
      ),
      AutoRoute(
        page: ProfilePaymentMethodRoute.page,
        path: '/profile-payment-method',
      ),
      AutoRoute(
        page: AddCreditPaymentRoute.page,
        path: '/add-credit-payment',
      ),
      AutoRoute(
        page: AddBankPaymentRoute.page,
        path: '/add-bank-payment',
      ),
      AutoRoute(
        page: AddWalletPaymentRoute.page,
        path: '/add-wallet-payment',
      ),
      AutoRoute(
        page: TechnicianDetailRoute.page,
        path: '/staffs/:id',
      ),
      AutoRoute(
        page: FamilyWalletRoute.page,
        path: '/wallet',
      ),
      AutoRoute(
        page: FamilyWalletDepositRoute.page,
        path: '/wallet-deposit',
      ),
      AutoRoute(
        page: FamilyWalletWithdrawRoute.page,
        path: '/wallet-withdraw',
      ),
      AutoRoute(
        page: FamilyWalletDepositSuccessRoute.page,
        path: '/wallet-deposit-success',
      ),
      AutoRoute(
        page: FamilyWalletWithdrawSuccessRoute.page,
        path: '/wallet-withdraw-success',
      ),
      AutoRoute(page: PaymentAddressRoute.page, path: '/payment-addresses'),
      AutoRoute(page: ConversationRoute.page, path: '/conversations'),
      AutoRoute(page: FavoriteRoute.page, path: '/favorites'),
      AutoRoute(
        page: HistoriesTransactionRoute.page,
        path: '/histories-transaction',
      ),
      AutoRoute(page: AccumulatedPointRoute.page, path: '/accumulates'),
      AutoRoute(
        page: MainRoute.page,
        path: "/m",
        children: [
          AutoRoute(page: TechnicianHomeRoute.page, path: 'technician_home'),
          AutoRoute(page: HomeRoute.page, path: 'home'),
          AutoRoute(page: ServiceListRoute.page, path: 'services/:type'),
          AutoRoute(page: TechnicianOrderRoute.page, path: 'technician_orders'),
          AutoRoute(page: OrderRoute.page, path: 'orders'),
          AutoRoute(page: ChatRoute.page, path: 'chats'),
          AutoRoute(page: ProfileRoute.page, path: 'profile'),
        ],
      ),
      AutoRoute(page: ReviewRoute.page, path: '/reviews/:orderId'),
      AutoRoute(page: ComplainRoute.page, path: '/complains/:orderId'),
      AutoRoute(
          page: TransactionComplainRoute.page,
          path: '/transaction-complains/:transactionId'),
      AutoRoute(page: NotificationRoute.page, path: '/notifications'),
      AutoRoute(
        page: ServiceDetailRoute.page,
        path: '/services/:id',
      ),
      AutoRoute(
        page: ComboDetailRoute.page,
        path: '/combos/:id',
      ),
      AutoRoute(
        page: ServiceRegistrationRoute.page,
        path: '/registration-services',
      ),
      AutoRoute(
        page: VoucherListRoute.page,
        path: '/vouchers',
      ),
      AutoRoute(
        page: VouchersDetailsRoute.page,
        path: '/vouchers/:id',
      ),
      AutoRoute(
        page: WalletListManagementRoute.page,
        path: '/tech-wallet-list',
      ),
      AutoRoute(
        page: WalletCommissionManagementRoute.page,
        path: '/tech-commission-wallet',
      ),
      AutoRoute(
        page: CustomerReferralListRoute.page,
        path: '/tech-referral-customers',
      ),
      AutoRoute(
        page: CustomerReferralDetailRoute.page,
        path: '/tech-referral-customers/:id',
      ),
      AutoRoute(
        page: TechnicianReferralListRoute.page,
        path: '/tech-referral-technicians',
      ),
      AutoRoute(
        page: TechnicianReferralDetailRoute.page,
        path: '/tech-referral-technicians/:id',
      ),
      AutoRoute(
        page: WalletFamilyManagementRoute.page,
        path: '/tech-family-wallet',
      ),
      AutoRoute(
        page: TechnicianOrderDetailRoute.page,
        path: '/tech-order-detail/:id',
      ),
      AutoRoute(
        page: ExpertiseTechnicianListRoute.page,
        path: '/expertise-technicians',
      ),
      AutoRoute(
        page: TechnicianReviewManagementRoute.page,
        path: '/technician-reviews',
      ),
      AutoRoute(
        page: TechnicianReviewDetailRoute.page,
        path: '/technician-review-detail/:id',
      ),
      AutoRoute(
        page: TechnicianComplainManagementRoute.page,
        path: '/technician-complains',
      ),
      AutoRoute(
        page: TechnicianTransactionManagementRoute.page,
        path: '/technician-transactions',
      ),
      AutoRoute(
        page: TechnicianCashTransactionRoute.page,
        path: '/technician-cash-transactions',
      ),
      AutoRoute(
        page: TechnicianStatisticRoute.page,
        path: '/statistic',
      ),
      AutoRoute(
        page: TechnicianAddCartRoute.page,
        path: '/add-new-card',
      ),
      AutoRoute(
        page: TechnicianCashManagementRoute.page,
        path: '/tech-cash-management',
      ),
      AutoRoute(
        page: WaitPaymentOrderListRoute.page,
        path: '/wait-payment-order-list',
      ),
      AutoRoute(
        page: WaitPaymentOrderDetailRoute.page,
        path: '/wait-payment-order-detail',
      ),
      AutoRoute(
        page: WaitPaymentOrderPaymentRoute.page,
        path: '/wait-payment-order-payment',
      ),
      AutoRoute(
        page: WaitPaymentWithdrawSuccessRoute.page,
        path: '/wait-payment-withdraw-success',
      ),
      AutoRoute(
        page: WalletCommissionTransactionRoute.page,
        path: '/tech-commission-transaction',
      ),
      AutoRoute(
        page: WalletFamilyTransactionRoute.page,
        path: '/tech-fhwallet-transaction',
      ),
      AutoRoute(
        page: WalletCommissionWithdrawRoute.page,
        path: '/tech-withdraw-commission',
      ),
      AutoRoute(
        page: ProfileQrScanRoute.page,
        path: '/profile-qr-scan',
      ),
      AutoRoute(page: HelpCenterRoute.page, path: '/help-center'),
      AutoRoute(
          page: HelpCenterComplainRoute.page, path: "/help-center-complain"),
      AutoRoute(
          page: HelpCenterTransactionRoute.page,
          path: "/help-center-transaction"),
      AutoRoute(page: HelpCenterWalletRoute.page, path: "/help-center-wallet"),
      AutoRoute(
        page: TechnicianNotificationRoute.page,
        path: '/technician-notification',
      ),
      AutoRoute(page: QrScanRoute.page, path: '/qr-scan'),
      AutoRoute(
        page: CollaboratorWalletCommissionManagementRoute.page,
        path: '/collaborator-commission-wallet',
      ),
      AutoRoute(
        page: CollaboratorWalletCommissionTransactionRoute.page,
        path: '/collaborator-commission-transaction',
      ),
      AutoRoute(
        page: CollaboratorWalletCommissionWithdrawRoute.page,
        path: '/collaborator-commission-withdraw',
      ),
      AutoRoute(
        page: ComplainDetailRoute.page,
        path: '/complain-detail/:id',
      ),
      AutoRoute(
        page: TechnicianComplainDetailRoute.page,
        path: '/tech-complain-detail/:id',
      ),
      AutoRoute(
        page: UpgradingAccountRoute.page,
        path: '/tech-upgrading-account',
      ),
      AutoRoute(
        page: UpgradeAccountSuccessRoute.page,
        path: '/tech-upgrading-account-success',
      ),
      AutoRoute(
        page: UpgradingAccountHistoriesRoute.page,
        path: '/tech-upgrading-account-transactions',
      ),
    ];
  }

  @override
  List<AutoRouteGuard> get guards => [
        // optionally add root guards here
      ];
}
