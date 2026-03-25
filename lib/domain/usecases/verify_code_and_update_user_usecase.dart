// dart
import 'package:raiseit/domain/repositories/auth_repository.dart';

class VerifyCodeAndUpdateUserUseCase {
  final AuthRepository _repository;

  VerifyCodeAndUpdateUserUseCase(this._repository);

  Future<void> call({
    required String verificationId,
    required String smsCode,
    required String phoneNumber,
  }) async {
    await _repository.verifySmsCodeAndLinkToCurrentUser(
      verificationId: verificationId,
      smsCode: smsCode,
    );

    await _repository.updateUserPhoneInFirestore(
      phoneNumber: phoneNumber,
    );
  }
}
