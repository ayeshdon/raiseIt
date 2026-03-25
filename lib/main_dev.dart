import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:raiseit/firebase/firebase_options_dev.dart';
import 'package:raiseit/presentation/main_page.dart';

import 'core/env/app_environment.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppConfig.init(AppEnvironment.dev);

  await Firebase.initializeApp(
    options: DevFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}
