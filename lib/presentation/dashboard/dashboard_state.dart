import '../../domain/entities/session_entity.dart';

abstract class DashboardState {
  const DashboardState();
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardSuccess extends DashboardState {
  final SessionEntity? activeSession;
  final List<SessionEntity> pastSessions;
  final bool hasUsedFreeSession;

  const DashboardSuccess({
    required this.activeSession,
    required this.pastSessions,
    required this.hasUsedFreeSession,
  });
}

class DashboardFailure extends DashboardState {
  final String message;
  const DashboardFailure({required this.message});
}
