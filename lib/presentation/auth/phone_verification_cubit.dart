// dart
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:raiseit/domain/usecases/start_phone_verification_usecase.dart';
import 'package:raiseit/domain/usecases/verify_code_and_update_user_usecase.dart';
import 'package:raiseit/presentation/auth/phone_verification_state.dart';

class PhoneVerificationCubit extends Cubit<PhoneVerificationState> {
  final StartPhoneVerificationUseCase _startPhoneVerificationUseCase;
  final VerifyCodeAndUpdateUserUseCase _verifyCodeAndUpdateUserUseCase;

  PhoneVerificationCubit(
      this._startPhoneVerificationUseCase,
      this._verifyCodeAndUpdateUserUseCase,
      ) : super(const PhoneVerificationState());

  Future<void> startVerification(String phoneNumber) async {
    emit(
      state.copyWith(
        status: PhoneVerificationStatus.sendingCode,
        phoneNumber: phoneNumber,
      ),
    );

    await _startPhoneVerificationUseCase(
      phoneNumber: phoneNumber,
      onCodeSent: (verificationId, resendToken) {
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.codeSent,
            verificationId: verificationId,
          ),
        );
      },
      onVerificationFailed: (FirebaseAuthException e) {
        emit(
          state.copyWith(
            status: PhoneVerificationStatus.failure,
            errorMessage: e.message ?? 'Verification failed',
          ),
        );
      },
      onVerificationCompleted: (PhoneAuthCredential credential) async {
        // auto-verification case (instant verification)
        final verificationId = state.verificationId;
        if (verificationId == null || state.phoneNumber == null) return;

        // we still need to complete with the received smsCode if available,
        // but for simplicity, rely on Firebase auto sign-in + Firestore update
        // Optional: directly link credential here
      },
      onCodeAutoRetrievalTimeout: (verificationId) {
        emit(
          state.copyWith(
            verificationId: verificationId,
          ),
        );
      },
    );
  }

  Future<void> submitCode(String smsCode) async {
    if (state.verificationId == null || state.phoneNumber == null) {
      emit(
        state.copyWith(
          status: PhoneVerificationStatus.failure,
          errorMessage: 'No verification in progress.',
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: PhoneVerificationStatus.verifying,
      ),
    );

    try {
      await _verifyCodeAndUpdateUserUseCase(
        verificationId: state.verificationId!,
        smsCode: smsCode,
        phoneNumber: state.phoneNumber!,
      );

      emit(
        state.copyWith(
          status: PhoneVerificationStatus.success,
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(
        state.copyWith(
          status: PhoneVerificationStatus.failure,
          errorMessage: e.message ?? 'Invalid code',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PhoneVerificationStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}