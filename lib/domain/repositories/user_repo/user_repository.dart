
import 'package:raiseit/domain/entities/userdata/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity?> getCurrentUser();
  Stream<UserEntity?> getCurrentUserStream();
}