// lib/firebase_options_dev.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DevFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DevFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC2eheIvHQHDLn62PMfXaRz7LtdJ5_8UvQ',
    appId: '1:354247453692:android:af21787db013715cd26079',
    messagingSenderId: '354247453692',
    projectId: 'raiseit-dev',
    storageBucket: 'raiseit-dev.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCLs1cod3P75hIjKV4Mv7YfiWIFdw1im5s',
    appId: '1:354247453692:ios:2b74cc37754c3f02d26079',
    messagingSenderId: '354247453692',
    projectId: 'raiseit-dev',
    storageBucket: 'raiseit-dev.firebasestorage.app',
    iosBundleId: 'com.app.raiseit.raiseit.dev',
  );
}