import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:raiseit/core/env/app_environment.dart';
import 'package:raiseit/firebase/firebase_options.dart';
import 'package:raiseit/presentation/main_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppConfig.init(AppEnvironment.dev);

  await Firebase.initializeApp(
    options: ProdFirebaseOptions.currentPlatform,
  );
  //await  setupServiceLocator();

  runApp(MyApp());
}
