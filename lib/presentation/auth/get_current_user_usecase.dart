import 'package:raiseit/domain/entities/app_user.dart';
import 'package:raiseit/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository _authRepository;

  GetCurrentUserUseCase(this._authRepository);

  AppUser? call() => _authRepository.getCurrentUser();
}