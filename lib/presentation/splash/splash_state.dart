import 'package:raiseit/domain/entities/app_user.dart';

enum SplashStatus { loading, authenticated, unauthenticated }

class SplashState {
  final SplashStatus status;
  final AppUser? user;

  const SplashState({this.status = SplashStatus.loading,this.user});

  SplashState copyWith({SplashStatus? status, required AppUser? user}) =>
      SplashState(status: status ?? this.status);
}