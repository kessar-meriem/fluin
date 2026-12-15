class LocalStudySession {
  final int? id;
  final String title;
  final int durationMinutes;
  final DateTime createdAt;

  const LocalStudySession({
    this.id,
    required this.title,
    required this.durationMinutes,
    required this.createdAt,
  });

  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'duration_minutes': durationMinutes,
    'created_at': createdAt.millisecondsSinceEpoch,
  };

  factory LocalStudySession.fromMap(Map<String, Object?> map) => LocalStudySession(
    id: map['id'] as int,
    title: map['title'] as String,
    durationMinutes: map['duration_minutes'] as int,
    createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
  );
}
