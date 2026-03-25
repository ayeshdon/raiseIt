import 'package:flutter/material.dart';
import 'package:raiseit/core/themes/app_theme.dart';
import 'package:raiseit/presentation/auth/phone_verification_page.dart';
import 'package:raiseit/presentation/splash/splash_page.dart';

import 'auth/authentication_page.dart';
import 'onboarding/onboarding_page.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const SplashPage(),
      routes: {
        AuthenticationPage.routeName: (context) => const AuthenticationPage(),
        OnboardingPage.routeName: (_) => const OnboardingPage(),
        PhoneVerificationPage.routeName: (_) => const PhoneVerificationPage(),
      },
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
      ],
    );
  }
}