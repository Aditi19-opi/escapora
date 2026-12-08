
import 'package:drift/drift.dart';
import 'books_table.dart';

class ReadingSessions extends Table {
  // Unique ID for each session
  IntColumn get localId => integer().autoIncrement()();

  // Which book was being read?
  IntColumn get bookLocalId =>
      integer().references(Books, #localId, onDelete: KeyAction.cascade)();

  // Internal timestamps
  DateTimeColumn get startedAt => dateTime()();

  DateTimeColumn get endedAt => dateTime().nullable()();
}
