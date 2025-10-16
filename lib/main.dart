import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:glasses/app_flavor_config.dart';
import 'package:glasses/application.dart';
import 'package:glasses/domain/services/fcm_service.dart';
import 'package:glasses/features/common/languages/language_bloc.dart';
import 'package:glasses/features/common/fh_wallet_bloc/fh_wallet_bloc.dart';
import 'package:glasses/features/feature_locator.dart';
import 'package:glasses/firebase_options.dart';
import 'package:glasses/services/realtime_notification_service.dart';
import 'package:glasses/setup_locator.dart';
import 'package:glasses/shared/utils/log_utils.dart';
import 'package:glasses/features/shared/services/notification_service.dart';

enum Flavor {
  development("development"),
  production("production");

  const Flavor(this.value);

  final String value;
}

abstract class IAppInitializer {
  Future<void> initialize();
}

class AppInitializer implements IAppInitializer {
  final AppFlavorConfig _flavorConfig;

  AppInitializer({AppFlavorConfig? flavorConfig})
      : _flavorConfig = flavorConfig ?? AppFlavorConfig();

  @override
  Future<void> initialize() async {
    await _initializeDependencies();
    await _initializeFirebase();
    await _initializeServices();
    _initializeBlocs();
  }

  Future<void> _initializeDependencies() async {
    await setupLocator();
    await _flavorConfig.initialize();
  }

  Future<void> _initializeFirebase() async {
    final flavor = _flavorConfig.flavor;
    LogUtils.i("Flavor: $flavor");

    if (flavor == Flavor.development.value) {
      await dotenv.load(fileName: "dev.env");
      await Firebase.initializeApp(
        options: DevelopmentFirebaseOptions.currentPlatform,
      );
    } else if (flavor == Flavor.production.value) {
      await dotenv.load(fileName: ".env");
      await Firebase.initializeApp(
        options: ProductionFirebaseOptions.currentPlatform,
      );
    }
  }

  Future<void> _initializeServices() async {
    final fcmService = FCMService();
    await fcmService.initialize();

    final notificationService = NotificationService();
    await notificationService.initialize();
  }

  void _initializeBlocs() {
    final languageBloc = featureLocator.get<LanguageBloc>();
    final fhWalletBloc = featureLocator.get<FhWalletBloc>();

    languageBloc.add(LanguageInitial());
    fhWalletBloc.add(InitialFhWalletEvent());
  }
}

Future<void> initFirebaseAuth() async {
  await Firebase.initializeApp();
  final auth = FirebaseAuth.instance;
  if (auth.currentUser == null) {
    await auth.signInAnonymously();
  }
  RealtimeNotificationService().setUserId(auth.currentUser!.uid);
}

Future<void> setupAppCheckDev() async {
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.appAttest,
  );
  await FirebaseAppCheck.instance.setTokenAutoRefreshEnabled(true);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appInitializer = AppInitializer();
  await appInitializer.initialize();
  await setupAppCheckDev();
  final auth = FirebaseAuth.instance;
  if (auth.currentUser == null) {
    await auth.signInAnonymously();
  }
  RealtimeNotificationService().setUserId(auth.currentUser!.uid);
  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<LanguageBloc>.value(
        value: featureLocator.get<LanguageBloc>(),
      ),
      BlocProvider<FhWalletBloc>.value(
        value: featureLocator.get<FhWalletBloc>(),
      ),
    ],
    child: const GlassesApplication(),
  ));
}
