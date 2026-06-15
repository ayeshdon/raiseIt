import '../entities/session_entity.dart';

abstract class DashboardRepository {
  Future<SessionEntity?> getActiveSession();
  Future<List<SessionEntity>> getPastSessions();
  Future<bool> hasUsedFreeSessionToday();
}