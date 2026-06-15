import '../entities/session_entity.dart';

class SessionModel extends SessionEntity {
  const SessionModel({
    required super.id,
    required super.title,
    required super.subject,
    required super.grade,
    required super.studentCount,
    required super.chitCount,
    required super.status,
    required super.createdAt,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) => SessionModel(
        id: json['id'] as String,
        title: json['title'] as String,
        subject: json['subject'] as String,
        grade: json['grade'] as String,
        studentCount: json['studentCount'] as int,
        chitCount: json['chitCount'] as int,
        status: SessionStatus.values.byName(json['status'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}