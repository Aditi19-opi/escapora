import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/books_table.dart';
import 'tables/reading_progress_table.dart';
import 'tables/reading_session_table.dart';
import 'daos/books_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Books,
    ReadingProgress,
    ReadingSessions,
  ],
  daos: [
    BooksDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'escapora'));

  @override
  int get schemaVersion => 1;
}
