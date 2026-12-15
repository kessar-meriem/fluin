import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/local_study_session.dart';

/// Local SQLite storage for study sessions (insert, read, update and delete).
class LocalStudyDatabase {
  LocalStudyDatabase._();
  static final instance = LocalStudyDatabase._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final path = p.join(await getDatabasesPath(), 'fluingua_study.db');
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE study_sessions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            duration_minutes INTEGER NOT NULL CHECK(duration_minutes BETWEEN 1 AND 600),
            created_at INTEGER NOT NULL
          )
        ''');
        await db.execute('CREATE INDEX idx_study_sessions_created ON study_sessions(created_at DESC)');
      },
    );
    return _database!;
  }

  Future<int> insertSession(LocalStudySession session) async =>
      (await database).insert('study_sessions', session.toMap()..remove('id'));

  Future<List<LocalStudySession>> getSessions() async {
    final rows = await (await database).query('study_sessions', orderBy: 'created_at DESC');
    return rows.map(LocalStudySession.fromMap).toList(growable: false);
  }

  Future<int> updateSession(LocalStudySession session) async {
    if (session.id == null) throw ArgumentError('A session id is required for update.');
    return (await database).update(
      'study_sessions',
      session.toMap()..remove('id'),
      where: 'id = ?',
      whereArgs: [session.id],
    );
  }

  Future<int> deleteSession(int id) async =>
      (await database).delete('study_sessions', where: 'id = ?', whereArgs: [id]);
}
