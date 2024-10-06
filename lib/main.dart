import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:glasses/application.dart';
import 'package:glasses/firebase_options.dart';
import 'package:glasses/setup_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  await Firebase.initializeApp(
    options: ProductionFirebaseOptions.currentPlatform,
  );
  await dotenv.load(fileName: ".env");
  runApp(GlassesApplication());
  // runApp(DevicePreview(
  //   enabled: !kReleaseMode && RemoteConfig().kPreviewEnabled,
  //   builder: (_) => GlassesApplication(),
  // ));
}
