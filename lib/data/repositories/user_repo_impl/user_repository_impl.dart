// lib/data/repositories/user_repository_impl.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:raiseit/domain/entities/userdata/user_entity.dart';
import 'package:raiseit/domain/repositories/user_repo/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseAuth _firebaseAuth;

  UserRepositoryImpl({required FirebaseAuth firebaseAuth})
      : _firebaseAuth = firebaseAuth;

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = _firebaseAuth.currentUser;
    return user != null ? _mapToEntity(user) : null;
  }

  @override
  Stream<UserEntity?> getCurrentUserStream() {
    return _firebaseAuth.authStateChanges().map((user) =>
        user != null ? _mapToEntity(user) : null);
  }

  UserEntity _mapToEntity(User user) {
    return UserEntity(
      uid: user.uid,
      displayName: user.displayName,
      email: user.email,
      photoUrl: user.photoURL,
    );
  }
}