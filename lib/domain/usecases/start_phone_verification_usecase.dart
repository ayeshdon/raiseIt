import 'package:firebase_auth/firebase_auth.dart';
import 'package:raiseit/domain/repositories/auth_repository.dart';

class StartPhoneVerificationUseCase {
  final AuthRepository _repository;

  StartPhoneVerificationUseCase(this._repository);

  Future<void> call({
    required String phoneNumber,
    required void Function(String verificationId, int? resendToken)
    onCodeSent,
    required void Function(FirebaseAuthException e) onVerificationFailed,
    required void Function(PhoneAuthCredential credential)
    onVerificationCompleted,
    required void Function(String verificationId) onCodeAutoRetrievalTimeout,
  }) {
    return _repository.startPhoneVerification(
      phoneNumber: phoneNumber,
      onCodeSent: onCodeSent,
      onVerificationFailed: onVerificationFailed,
      onVerificationCompleted: onVerificationCompleted,
      onCodeAutoRetrievalTimeout: onCodeAutoRetrievalTimeout,
    );
  }
}