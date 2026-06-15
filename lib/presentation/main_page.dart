import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:raiseit/core/themes/app_theme.dart';
import 'package:raiseit/data/repositories/dashboard_repository_impl.dart';
import 'package:raiseit/data/repositories/user_repo_impl/user_repository_impl.dart';
import 'package:raiseit/domain/repositories/dashboard_repository.dart';
import 'package:raiseit/presentation/dashboard/dashboard_bloc.dart';
import 'package:raiseit/presentation/dashboard/dashboard_event.dart';
import 'package:raiseit/presentation/dashboard/ui/dashboard_screen.dart';
import 'package:raiseit/presentation/dashboard/usecase/get_dashboard_data_use_case.dart';
import 'package:raiseit/presentation/splash/splash_page.dart';
import 'package:raiseit/presentation/user/user_bloc.dart';
import 'package:raiseit/presentation/user/user_event.dart';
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
        DashboardScreen.routeName: (_) => MultiBlocProvider(providers: [
              BlocProvider<UserBloc>(
                  create: (_) => UserBloc(
                      userRepository: UserRepositoryImpl(
                          firebaseAuth: FirebaseAuth.instance))
                    ..add(const UserFetched())),
              BlocProvider<DashboardBloc>(
                  create: (_) => DashboardBloc(
                      getDashboardUseCase: const GetDashboardDataUseCase(
                          repository: DashboardRepositoryImpl()))
                    ..add(const DashboardLoaded())),
            ], child: const DashboardScreen())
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
