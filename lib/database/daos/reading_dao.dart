import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/reading_progress_table.dart';
import '../tables/reading_session_table.dart';

part 'reading_dao.g.dart';

@DriftAccessor(tables: [ReadingProgress, ReadingSessions])
class ReadingDao extends DatabaseAccessor<AppDatabase> with _$ReadingDaoMixin {
  ReadingDao(super.db);

  Future<int> insertReadingProgress(
    ReadingProgressCompanion progress,
  ) {
    return into(readingProgress).insert(progress);
  }

  Future<int> insertReadingSession(
    ReadingSessionsCompanion session,
  ) {
    return into(readingSessions).insert(session);
  }

  Future<List<ReadingProgressData>> getReadingProgress(int bookLocalId) {
    return (select(readingProgress)
          ..where((progress) => progress.bookLocalId.equals(bookLocalId)))
        .get();
  }

  Future<List<ReadingSession>> getReadingSessions(int bookLocalId) {
    return (select(readingSessions)
          ..where((session) => session.bookLocalId.equals(bookLocalId)))
        .get();
  }

  Future<ReadingProgressData?> getProgressForBook(int bookLocalId) {
    return (select(readingProgress)
          ..where((progress) => progress.bookLocalId.equals(bookLocalId)))
        .getSingleOrNull();
  }
}
