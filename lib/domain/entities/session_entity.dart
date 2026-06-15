enum SessionStatus { live, ended, paused }

class SessionEntity {
  final String id;
  final String title;
  final String subject;
  final String grade;
  final int studentCount;
  final int chitCount;
  final SessionStatus status;
  final DateTime createdAt;

  const SessionEntity({
    required this.id,
    required this.title,
    required this.subject,
    required this.grade,
    required this.studentCount,
    required this.chitCount,
    required this.status,
    required this.createdAt,
  });
}