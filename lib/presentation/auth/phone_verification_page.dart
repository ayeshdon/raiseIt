// dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:raiseit/data/repositories/auth_repository_impl.dart';
import 'package:raiseit/domain/usecases/start_phone_verification_usecase.dart';
import 'package:raiseit/domain/usecases/verify_code_and_update_user_usecase.dart';
import 'package:raiseit/presentation/auth/phone_verification_cubit.dart';
import 'package:raiseit/presentation/auth/phone_verification_state.dart';

class PhoneVerificationPage extends StatelessWidget {
  static const String routeName = '/phoneVerification';

  const PhoneVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final repo = AuthRepositoryImpl(
          FirebaseAuth.instance,
          FirebaseFirestore.instance,
          GoogleSignIn(),
        );
        final startUseCase = StartPhoneVerificationUseCase(repo);
        final verifyUseCase = VerifyCodeAndUpdateUserUseCase(repo);
        return PhoneVerificationCubit(startUseCase, verifyUseCase);
      },
      child: const _PhoneVerificationView(),
    );
  }
}

class _PhoneVerificationView extends StatefulWidget {
  const _PhoneVerificationView({super.key});

  @override
  State<_PhoneVerificationView> createState() =>
      _PhoneVerificationViewState();
}

class _PhoneVerificationViewState extends State<_PhoneVerificationView> {
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PhoneVerificationCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mobile Verification'),
      ),
      body: BlocConsumer<PhoneVerificationCubit, PhoneVerificationState>(
        listener: (context, state) {
          if (state.status == PhoneVerificationStatus.failure &&
              state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!)),
            );
          }

          if (state.status == PhoneVerificationStatus.success) {
            // phone verified and Firestore updated
            Navigator.of(context).pushReplacementNamed(
              '/home', // replace with your home route
            );
          }
        },
        builder: (context, state) {
          final isSendingCode =
              state.status == PhoneVerificationStatus.sendingCode;
          final isVerifying =
              state.status == PhoneVerificationStatus.verifying;

          final codeSent =
              state.status == PhoneVerificationStatus.codeSent ||
                  state.status == PhoneVerificationStatus.verifying ||
                  state.status == PhoneVerificationStatus.success;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Mobile number',
                    hintText: '+15555555555',
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: isSendingCode
                      ? null
                      : () {
                    final phone = _phoneController.text.trim();
                    if (phone.isEmpty) return;
                    cubit.startVerification(phone);
                  },
                  child: isSendingCode
                      ? const CircularProgressIndicator()
                      : const Text('Send code'),
                ),
                const SizedBox(height: 24),
                if (codeSent) ...[
                  TextField(
                    controller: _codeController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: const InputDecoration(
                      labelText: 'Verification code',
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: isVerifying
                        ? null
                        : () {
                      final code = _codeController.text.trim();
                      if (code.length != 6) return;
                      cubit.submitCode(code);
                    },
                    child: isVerifying
                        ? const CircularProgressIndicator()
                        : const Text('Verify'),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}