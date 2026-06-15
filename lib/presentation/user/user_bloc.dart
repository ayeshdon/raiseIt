import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:raiseit/domain/repositories/user_repo/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository userRepository;

  UserBloc({required this.userRepository}) : super(const UserInitial()) {
    on<UserFetched>(_onUserFetched);
    _subscribeToUserChanges();
  }

  Future<void> _onUserFetched(UserFetched event, Emitter<UserState> emit) async {
    try {
      final user = await userRepository.getCurrentUser();
      if (user != null) {
        emit(UserLoaded(user: user));
      }
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  void _subscribeToUserChanges() {
    userRepository.getCurrentUserStream().listen((user) {
      if (user != null) {
        emit(UserLoaded(user: user));
      }
    });
  }
}