import 'package:flutter/material.dart';
import '../onboarding/onboarding_page.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:raiseit/data/repositories/auth_repository_impl.dart';
import 'package:raiseit/presentation/auth/get_current_user_usecase.dart';
import 'package:raiseit/presentation/dashboard/ui/dashboard_screen.dart';
import 'package:raiseit/presentation/splash/splash_cubit.dart';
import 'package:raiseit/presentation/splash/splash_state.dart';

class SplashPage extends StatelessWidget {
  static const String routeName = '/';

  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final repo = AuthRepositoryImpl(
          FirebaseAuth.instance,
          FirebaseFirestore.instance,
          GoogleSignIn(),
        );
        return SplashCubit(GetCurrentUserUseCase(repo))..checkAuthStatus();
      },
      child: const _SplashView(),
    );
  }
}

class _SplashView extends StatelessWidget {
  const _SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state.status == SplashStatus.authenticated) {
          Navigator.of(context).pushReplacementNamed(DashboardScreen.routeName);
        } else if (state.status == SplashStatus.unauthenticated) {
          Navigator.of(context).pushReplacementNamed(OnboardingPage.routeName);
        }
      },
      child: _splashContent(),
    );
  }

  _splashContent() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/onboarding/img_splash.png', // put your image here
              width: 160,
              height: 160,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
