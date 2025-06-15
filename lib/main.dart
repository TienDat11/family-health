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
import 'package:glasses/setup_locator.dart';
import 'package:glasses/shared/utils/log_utils.dart';

enum Flavor {
  development("development"),
  production("production");

  const Flavor(this.value);

  final String value;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  await AppFlavorConfig().initialize();
  final flavor = AppFlavorConfig().flavor;

  LogUtils.i("Flavor: ${AppFlavorConfig().flavor}");
  // Initialize Firebase
  if (AppFlavorConfig().flavor == Flavor.development.value) {
    await dotenv.load(fileName: "dev.env");
    await Firebase.initializeApp(
      options: DevelopmentFirebaseOptions.currentPlatform,
    );
  }

  if (flavor == Flavor.production.value) {
    await dotenv.load(fileName: ".env");
    await Firebase.initializeApp(
      options: ProductionFirebaseOptions.currentPlatform,
    );
  }

  // Initialize FCM
  final fcmService = FCMService();
  await fcmService.initialize();

  late LanguageBloc language = featureLocator.get<LanguageBloc>();
  late FhWalletBloc fhWallet = featureLocator.get<FhWalletBloc>();
  language.add(LanguageInitial());
  fhWallet.add(InitialFhWalletEvent());

  runApp(MultiBlocProvider(
    providers: [
      BlocProvider<LanguageBloc>.value(value: language),
      BlocProvider<FhWalletBloc>.value(value: fhWallet),
    ],
    child: GlassesApplication(),
  ));
}
