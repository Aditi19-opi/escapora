import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'tables/books_table.dart';
import 'tables/reading_progress_table.dart';
import 'tables/reading_session_table.dart';
import 'daos/books_dao.dart';
import 'daos/reading_dao.dart';
part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Books,
    ReadingProgress,
    ReadingSessions,
  ],
  daos: [
    BooksDao,
    ReadingDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'escapora'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          // Temporarily disable foreign key enforcement.
          await customStatement('PRAGMA foreign_keys = OFF');

          await transaction(() async {
            if (from < 2) {
              // Rebuild ReadingProgress with the new foreign key.
              await m.alterTable(
                TableMigration(readingProgress),
              );

              // Rebuild ReadingSessions with the new foreign key.
              await m.alterTable(
                TableMigration(readingSessions),
              );
            }
          });

          // Check whether the migration created invalid relationships.
          final violations = await customSelect(
            'PRAGMA foreign_key_check',
          ).get();

          assert(
            violations.isEmpty,
            'Foreign key violations: ${violations.map((row) => row.data)}',
          );
        },
        beforeOpen: (details) async {
          // Enable foreign key enforcement for normal database operations.
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
