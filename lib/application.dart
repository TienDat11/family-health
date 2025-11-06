import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glasses/features/app_router.dart';
import 'package:glasses/features/common/languages/language_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/features/shared/services/notification_service.dart';
import 'package:glasses/features/app_router.gr.dart';
import 'package:glasses/generated/l10n.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/global_key_utils.dart';

abstract class INavigationService {
  void navigateToRoute(String route);
}

class AppNavigationService implements INavigationService {
  AppNavigationService._();
  static final AppNavigationService instance = AppNavigationService._();
  late AppRouter _appRouter;

  void init(AppRouter router) {
    _appRouter = router;
  }

  @override
  void navigateToRoute(String route) {
    if (route.startsWith('/histories-transaction')) {
      _appRouter.pushNamed(route);
      return;
    }

    switch (route) {
      case '/':
      case '/splash':
        _appRouter.replaceAll([const SplashRoute()]);
        break;
      case '/notification':
        _appRouter.push(const NotificationRoute());
        break;
      case '/oops':
        _appRouter.push(const OopsRoute());
        break;
      case '/technician-notification':
        _appRouter.push(const TechnicianNotificationRoute());
        break;
    }
  }

  void navigateToTechOrderDetail(String orderId, String technicianOrderId) {
    _appRouter.push(TechnicianOrderDetailRoute(
      orderId: orderId,
      technicianOrderId: technicianOrderId,
    ));
  }

  void navigateToOrderDetail(String id) {
    _appRouter.push(OrderDetailRoute(id: id));
  }

  void navigateToComplaintDetail(String id) {
    _appRouter.push(ComplainDetailRoute(id: id));
  }

  void navigateToTechComplaintDetail(String id) {
    _appRouter.push(TechnicianComplainDetailRoute(complainId: id));
  }
}

class GlassesApplication extends StatefulWidget {
  const GlassesApplication({super.key});

  @override
  State<GlassesApplication> createState() => _GlassesApplicationState();
}

class _GlassesApplicationState extends State<GlassesApplication> {
  final _appRouter = AppRouter();

  @override
  void initState() {
    super.initState();
    _initializeServices();
  }

  Future<void> _initializeServices() async {
    await _initializeLocationServices();
    _setupNotificationNavigation();
  }

  Future<void> _initializeLocationServices() async {
    await LocationServices().requestLocationPermission();
    LocationServices().getCurrentLocation();
  }

  void _setupNotificationNavigation() {
    AppNavigationService.instance.init(_appRouter);

    UnifiedNotificationService.setNavigationCallback(
        AppNavigationService.instance.navigateToRoute);

    UnifiedNotificationService.setTechOrderDetailCallback(
        AppNavigationService.instance.navigateToTechOrderDetail);

    UnifiedNotificationService.setOrderDetailCallback(
        AppNavigationService.instance.navigateToOrderDetail);

    UnifiedNotificationService.setComplaintDetailCallback(
        AppNavigationService.instance.navigateToComplaintDetail);

    UnifiedNotificationService.setTechComplaintDetailCallback(
        AppNavigationService.instance.navigateToTechComplaintDetail);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, state) {
        return ScreenUtilInit(
          designSize: const Size(390, 844),
          minTextAdapt: true,
          splitScreenMode: true,
          enableScaleText: () => false,
          child: MaterialApp.router(
            key: GlobalKeyUtils.navigatorKey,
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            locale: state.locale,
            builder: DevicePreview.appBuilder,
            supportedLocales: S.delegate.supportedLocales,
            routerDelegate: _appRouter.delegate(),
            routeInformationParser: _appRouter.defaultRouteParser(),
            routeInformationProvider: _appRouter.routeInfoProvider(),
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
          ),
        );
      },
    );
  }
}
