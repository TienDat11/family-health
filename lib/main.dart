import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glasses/data/datasources/remote/remote_config.dart';
import 'package:glasses/features/app_router.dart';
import 'package:glasses/setup_locator.dart';
import 'package:glasses/generated/l10n.dart';
import 'package:glasses/shared/utils/toast_utils.dart';

Future<void> main() async {
  setupLocator();
  await dotenv.load(fileName: ".env");
  WidgetsFlutterBinding.ensureInitialized();
  runApp(GlassesApplication());
  // runApp(DevicePreview(
  //   enabled: !kReleaseMode && RemoteConfig().kPreviewEnabled,
  //   builder: (_) => GlassesApplication(),
  // ));
}

class GlassesApplication extends StatelessWidget {
  final _appRouter = AppRouter();

  GlassesApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      enableScaleText: () => false,
      child: MaterialApp.router(
        key: ToastUtils.navigatorKey,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        locale: const Locale('vi'),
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
  }
}
