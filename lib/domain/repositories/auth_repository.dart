import 'package:firebase_auth/firebase_auth.dart';
import 'package:raiseit/domain/entities/app_user.dart';

abstract class AuthRepository {
  Future<AppUser> signInWithGoogle();
  AppUser? getCurrentUser();

  Future<void> startPhoneVerification({
    required String phoneNumber,
    required void Function(String verificationId, int? resendToken) onCodeSent,
    required void Function(FirebaseAuthException e) onVerificationFailed,
    required void Function(PhoneAuthCredential credential)
        onVerificationCompleted,
    required void Function(String verificationId) onCodeAutoRetrievalTimeout,
  });

  Future<void> verifySmsCodeAndLinkToCurrentUser({
    required String verificationId,
    required String smsCode,
  });

  Future<void> updateUserPhoneInFirestore({
    required String phoneNumber,
  });
}
