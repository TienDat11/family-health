import 'package:auto_route/auto_route.dart';
import 'package:glasses/features/app_router.gr.dart';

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
      AutoRoute(page: EnterOTPRoute.page, path: '/otp'),
      AutoRoute(page: SucceedOtpRoute.page, path: '/otp-succeed'),
      AutoRoute(page: ForgotPasswordRoute.page, path: '/forgot-password'),
      AutoRoute(page: ResetPasswordRoute.page, path: '/reset-password'),
      AutoRoute(page: CartRoute.page, path: '/cart'),
      AutoRoute(page: OrderDetailRoute.page, path: '/order-detail'),
      AutoRoute(
        page: MainRoute.page,
        path: "/m",
        children: [
          AutoRoute(page: HomeRoute.page, path: 'home'),
          AutoRoute(page: ServiceListRoute.page, path: 'services'),
          AutoRoute(page: OrderRoute.page, path: 'orders'),
          AutoRoute(page: NotificationRoute.page, path: 'notifications'),
          AutoRoute(page: ProfileRoute.page, path: 'profile'),
          AutoRoute(page: SignInRoute.page, path: 'sign-in'),
        ],
      ),
      AutoRoute(page: ServiceDetailRoute.page, path: '/service-detail'),
    ];
  }

  @override
  List<AutoRouteGuard> get guards => [
        // optionally add root guards here
      ];
}
