import 'package:raiseit/domain/entities/app_user.dart';
import 'package:raiseit/domain/repositories/auth_repository.dart';

class SignInWithGoogleUseCase {
  final AuthRepository _authRepository;

  SignInWithGoogleUseCase(this._authRepository);

  Future<AppUser> call() {
    return _authRepository.signInWithGoogle();
  }
}