import 'package:raiseit/domain/entities/userdata/user_entity.dart';

abstract class UserState {
  const UserState();
}

class UserInitial extends UserState {
  const UserInitial();
}

class UserLoaded extends UserState {
  final UserEntity user;
  const UserLoaded({required this.user});
}

class UserError extends UserState {
  final String message;
  const UserError({required this.message});
}