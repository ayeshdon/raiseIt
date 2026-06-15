import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:raiseit/presentation/auth/get_current_user_usecase.dart';
import 'package:raiseit/presentation/splash/splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final GetCurrentUserUseCase _getCurrentUser;

  SplashCubit(this._getCurrentUser) : super(const SplashState());

  Future<void> checkAuthStatus() async {
    // Small delay to allow splash branding to show
    await Future.delayed(const Duration(seconds: 2));

    final user = _getCurrentUser();
    if (user != null) {
      emit(state.copyWith(status: SplashStatus.authenticated, user: user));
    } else {
      emit(state.copyWith(status: SplashStatus.unauthenticated, user: null));
    }
  }
}
