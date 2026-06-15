
import 'package:raiseit/domain/entities/session_entity.dart';
import 'package:raiseit/domain/repositories/dashboard_repository.dart';

class TutorDashboardData {
  final SessionEntity? activeSession;
  final List<SessionEntity> pastSessions;
  final bool hasUsedFreeSession;

  const TutorDashboardData({
    required this.activeSession,
    required this.pastSessions,
    required this.hasUsedFreeSession,
  });
}

class GetDashboardDataUseCase {
  final DashboardRepository repository;

  const GetDashboardDataUseCase({required this.repository});

  Future<TutorDashboardData> call() async {
    final results = await Future.wait([
      repository.getActiveSession(),
      repository.getPastSessions(),
      repository.hasUsedFreeSessionToday(),
    ]);

    return TutorDashboardData(
      activeSession: results[0] as SessionEntity?,
      pastSessions: results[1] as List<SessionEntity>,
      hasUsedFreeSession: results[2] as bool,
    );
  }
}