import 'package:raiseit/domain/model/session_model.dart';
import 'package:raiseit/domain/repositories/dashboard_repository.dart';

import '../../domain/entities/session_entity.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl();

  @override
  Future<SessionEntity?> getActiveSession() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return SessionModel(
      id: 'session_001',
      title: 'Physics — Grade 11',
      subject: 'Physics',
      grade: 'Grade 11',
      studentCount: 5,
      chitCount: 8,
      status: SessionStatus.live,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<List<SessionEntity>> getPastSessions() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      SessionModel(
        id: 'session_002',
        title: 'Chemistry — Gr.10',
        subject: 'Chemistry',
        grade: 'Grade 10',
        studentCount: 0,
        chitCount: 12,
        status: SessionStatus.ended,
        createdAt: DateTime(2025, 4, 30),
      ),
      SessionModel(
        id: 'session_003',
        title: 'Maths — Gr.11',
        subject: 'Maths',
        grade: 'Grade 11',
        studentCount: 0,
        chitCount: 7,
        status: SessionStatus.ended,
        createdAt: DateTime(2025, 4, 28),
      ),
      SessionModel(
        id: 'session_004',
        title: 'Physics — Gr.9',
        subject: 'Physics',
        grade: 'Grade 9',
        studentCount: 0,
        chitCount: 15,
        status: SessionStatus.ended,
        createdAt: DateTime(2025, 4, 25),
      ),
    ];
  }

  @override
  Future<bool> hasUsedFreeSessionToday() async => true;
}
