import 'package:auto_route/auto_route.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/features/pages/otp/succeed_otp_screen.dart';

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
      AutoRoute(
        page: MainRoute.page,
        path: "/m",
        children: [
          AutoRoute(page: HomeRoute.page, path: 'home'),
          AutoRoute(page: ChatRoute.page, path: 'chat'),
          AutoRoute(page: NotificationRoute.page, path: 'notifications'),
          AutoRoute(page: ProfileRoute.page, path: 'profile'),
          AutoRoute(page: SignInRoute.page, path: 'sign-in'),
        ],
      ),
    ];
  }

  @override
  List<AutoRouteGuard> get guards => [
        // optionally add root guards here
      ];
}
