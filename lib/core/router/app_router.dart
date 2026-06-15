import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:raiseit/presentation/splash/splash_page.dart';
import 'package:raiseit/presentation/auth/authentication_page.dart';
import 'package:raiseit/presentation/onboarding/onboarding_page.dart';
import 'package:raiseit/presentation/dashboard/ui/dashboard_screen.dart';
import 'package:raiseit/presentation/user/user_bloc.dart';
import 'package:raiseit/data/repositories/user_repo_impl/user_repository_impl.dart';
import 'package:raiseit/presentation/dashboard/dashboard_bloc.dart';
import 'package:raiseit/presentation/dashboard/usecase/get_dashboard_data_use_case.dart';
import 'package:raiseit/data/repositories/dashboard_repository_impl.dart';
import 'package:raiseit/presentation/user/user_event.dart';
import 'package:raiseit/presentation/dashboard/dashboard_event.dart';

/// Centralized router for the app using go_router.

class AuthChangeNotifier extends ChangeNotifier {
  AuthChangeNotifier() {
    _sub = FirebaseAuth.instance.authStateChanges().listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<User?> _sub;

  User? get currentUser => FirebaseAuth.instance.currentUser;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

final AuthChangeNotifier authChangeNotifier = AuthChangeNotifier();

final GoRouter appRouter = GoRouter(
  initialLocation: SplashPage.routeName,
  refreshListenable: authChangeNotifier,
  debugLogDiagnostics: false,
  routes: <RouteBase>[
    GoRoute(
      path: SplashPage.routeName,
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AuthenticationPage.routeName,
      name: 'auth',
      builder: (context, state) => const AuthenticationPage(),
    ),
    GoRoute(
      path: OnboardingPage.routeName,
      name: 'onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return child;
      },
      routes: [
        GoRoute(
          path: DashboardScreen.routeName,
          name: 'dashboard',
          builder: (context, state) {
            return MultiBlocProvider(
              providers: [
                BlocProvider<UserBloc>(
                  create: (_) => UserBloc(
                    userRepository: UserRepositoryImpl(firebaseAuth: FirebaseAuth.instance),
                  )..add(const UserFetched()),
                ),
                BlocProvider<DashboardBloc>(
                  create: (_) => DashboardBloc(
                    getDashboardUseCase: const GetDashboardDataUseCase(
                      repository: DashboardRepositoryImpl(),
                    ),
                  )..add(const DashboardLoaded()),
                ),
              ],
              child: const DashboardScreen(),
            );
          },
        ),
      ],
    ),
  ],
  redirect: (context, state) {
    final user = authChangeNotifier.currentUser;
    final currentPath = state.uri.path;
    final loggingIn = currentPath == AuthenticationPage.routeName || currentPath == OnboardingPage.routeName;
    if (user == null && currentPath.startsWith(DashboardScreen.routeName)) {
      return OnboardingPage.routeName;
    }
    if (user != null && loggingIn) {
      return DashboardScreen.routeName;
    }
    return null;
  },
  errorBuilder: (context, state) => Scaffold(
    body: Center(child: Text('Page not found: ${state.uri.toString()}')),
  ),
);
