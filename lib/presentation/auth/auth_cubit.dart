import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:raiseit/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:raiseit/presentation/auth/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final SignInWithGoogleUseCase _signInWithGoogle;

  AuthCubit(this._signInWithGoogle) : super(const AuthState());

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(status: AuthStatus.loading, errorMessage: null));
    try {
      await _signInWithGoogle();
      emit(state.copyWith(status: AuthStatus.success));
    } catch (e) {
      debugPrint("Error during Google Sign-In: ${e.toString()}");
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
