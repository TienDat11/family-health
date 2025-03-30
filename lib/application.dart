import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glasses/features/app_router.dart';
import 'package:glasses/features/common/languages/language_bloc.dart';
import 'package:glasses/generated/l10n.dart';
import 'package:glasses/services/location_services.dart';
import 'package:glasses/shared/utils/global_key_utils.dart';
import 'package:glasses/shared/utils/log_utils.dart';

class GlassesApplication extends StatefulWidget {
  GlassesApplication({super.key});

  @override
  State<GlassesApplication> createState() => _GlassesApplicationState();
}

class _GlassesApplicationState extends State<GlassesApplication> {
  final _appRouter = AppRouter();

  @override
  void initState() {
    super.initState();
    LocationServices().requestLocationPermission().then((value) {
      LocationServices().getCurrentLocation();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(builder: (context, state) {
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
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
            ),
            useMaterial3: true,
          ),
        ),
      );
    });
  }
}
