import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:raiseit/core/extension/them_extension.dart';
import 'package:raiseit/core/utils/context_l10n.dart';
import 'package:raiseit/data/repositories/auth_repository_impl.dart';
import 'package:raiseit/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:raiseit/presentation/auth/auth_cubit.dart';
import 'package:raiseit/presentation/auth/auth_state.dart';
import 'package:raiseit/presentation/auth/social_login_button.dart';
import 'package:raiseit/presentation/dashboard/ui/dashboard_screen.dart';

class AuthenticationPage extends StatelessWidget {
  static const String routeName = '/authentication';

  const AuthenticationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final googleSignIn = GoogleSignIn();
        final repo = AuthRepositoryImpl(
          FirebaseAuth.instance,
          FirebaseFirestore.instance,
          googleSignIn,
        );
        final useCase = SignInWithGoogleUseCase(repo);
        return AuthCubit(useCase);
      },
      child: const _AuthenticationView(),
    );
  }
}

class _AuthenticationView extends StatelessWidget {
  const _AuthenticationView({super.key});

  @override
  Widget build(BuildContext context) {
    // final colorScheme = Theme.of(context).colorScheme;
    // final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.success) {
              Navigator.of(context).pushReplacementNamed(
                DashboardScreen.routeName,
              );
            } else if (state.status == AuthStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage ?? 'Error')),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),
                Text(
                  context.l10n.welcomeBack,
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  context.l10n.authSubtitle,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onBackground.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
                Container(height: 70),
                Image.asset('assets/images/auth/img_auth_banner.png'),
                const Spacer(),
                SocialButton(
                  text: context.l10n.continueWIthGoogle,
                  assetIconPath: 'assets/images/auth/img_google.png',
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black87,
                  onPressed: () {
                    context.read<AuthCubit>().signInWithGoogle();
                  },
                ),
                const SizedBox(height: 12),
                SocialButton(
                  text: context.l10n.continueWIthFacebook,
                  assetIconPath: 'assets/images/auth/img_fb.png',
                  backgroundColor: const Color(0xFF1877F2),
                  foregroundColor: Colors.white,
                  onPressed: () {
                    // TODO: call your Facebook sign-in logic
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'By continuing, you agree to our ',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onBackground.withOpacity(0.6),
                      ),
                    ),
                    Text(
                      'Terms',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      ' and ',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onBackground.withOpacity(0.6),
                      ),
                    ),
                    Text(
                      'Privacy Policy',
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
