import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class ProdFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'ProdFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAxQ1Vm6OepodtASfLq_8tJOPJ-QuBx9TM',
    appId: '1:274323512933:android:4ba4cbe7711257658ff08c',
    messagingSenderId: '274323512933',
    projectId: 'raiseit-prod',
    storageBucket: 'raiseit-prod.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyAYn3ReNQOAPWM57U2Cvq7_zQ9bMFqbsW0',
    appId: '1:274323512933:ios:007172ea401183ef8ff08c',
    messagingSenderId: '274323512933',
    projectId: 'raiseit-prod',
    storageBucket: 'raiseit-prod.firebasestorage.app',
    iosBundleId: 'com.app.raiseit.raiseit',
  );
}