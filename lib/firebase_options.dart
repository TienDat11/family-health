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
    apiKey: 'AIzaSyAP3BIo-AEcgwsc826DnC-uKIyDSn9Xk0w',
    appId: '1:759064475369:android:f09fd587e30ecf07f0a278',
    messagingSenderId: '759064475369',
    projectId: 'fir-push-notification-45a4d',
    storageBucket: 'fir-push-notification-45a4d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAjpuGxw_SKjoYhGO0EBknxhOmkDEc3XJo',
    appId: '1:759064475369:ios:f2a5cccc34e97bf6f0a278',
    messagingSenderId: '759064475369',
    projectId: 'fir-push-notification-45a4d',
    storageBucket: 'fir-push-notification-45a4d.firebasestorage.app',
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
    apiKey: 'AIzaSyAP3BIo-AEcgwsc826DnC-uKIyDSn9Xk0w',
    appId: '1:759064475369:android:f09fd587e30ecf07f0a278',
    messagingSenderId: '759064475369',
    projectId: 'fir-push-notification-45a4d',
    storageBucket: 'fir-push-notification-45a4d.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAjpuGxw_SKjoYhGO0EBknxhOmkDEc3XJo',
    appId: '1:759064475369:ios:f2a5cccc34e97bf6f0a278',
    messagingSenderId: '759064475369',
    projectId: 'fir-push-notification-45a4d',
    storageBucket: 'fir-push-notification-45a4d.firebasestorage.app',
    iosBundleId: 'com.hifiveplus.familyhealth',
  );
}
