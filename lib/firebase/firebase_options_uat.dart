// lib/firebase_options_dev.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class UatFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'UatFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBnYN9_Yokk9chJVuTx6luGxE0Rcbx3P_Q',
    appId: '1:752475725106:android:ca5ad2acdec76c81b4cb2b',
    messagingSenderId: '752475725106',
    projectId: 'raiseit-uat',
    storageBucket: 'raiseit-uat.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDfHeEJgeJ-IzvlSv8Tdpq_N65KCuwzQPg',
    appId: '1:752475725106:ios:3fdd6d88d14368acb4cb2b',
    messagingSenderId: '752475725106',
    projectId: 'raiseit-uat',
    storageBucket: 'raiseit-uat.firebasestorage.app',
    iosBundleId: 'com.app.raiseit.raiseit.uat',
  );
}
