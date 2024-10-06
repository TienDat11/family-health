import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DevelopmentFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return throw UnsupportedError(
        'DefaultFirebaseOptions are not supported for this platform.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAf7mtZJX7x_sJGCcfa6R6eqtTrZlRv-sY',
    appId: '1:110598576873:android:9dceffb4789946f5c6ee78',
    messagingSenderId: '110598576873',
    projectId: 'family-health-dev',
    storageBucket: 'family-health-dev.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC8yQ0ND5TEPHVs4mmeWtt_OK8ydCGOj4s',
    appId: '1:110598576873:ios:425b29a3eed7d1e8c6ee78',
    messagingSenderId: '110598576873',
    projectId: 'family-health-dev',
    storageBucket: 'family-health-dev.appspot.com',
    iosClientId: '',
    iosBundleId: 'com.hifiveplus.familyhealth',
  );
}

class ProductionFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return throw UnsupportedError(
        'DefaultFirebaseOptions are not supported for this platform.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAf7mtZJX7x_sJGCcfa6R6eqtTrZlRv-sY',
    appId: '1:110598576873:android:9dceffb4789946f5c6ee78',
    messagingSenderId: '110598576873',
    projectId: 'family-health-dev',
    storageBucket: 'family-health-dev.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC8yQ0ND5TEPHVs4mmeWtt_OK8ydCGOj4s',
    appId: '1:110598576873:ios:425b29a3eed7d1e8c6ee78',
    messagingSenderId: '110598576873',
    projectId: 'family-health-dev',
    storageBucket: 'family-health-dev.appspot.com',
    iosClientId: '',
    iosBundleId: 'com.hifiveplus.familyhealth',
  );
}
