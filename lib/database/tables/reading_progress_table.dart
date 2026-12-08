
import 'package:drift/drift.dart';
import 'books_table.dart';

class ReadingProgress extends Table {
  // Internal ID for this progress record
  IntColumn get localId => integer().autoIncrement()();

  // Connects progress to a book
  IntColumn get bookLocalId =>
      integer().references(Books, #localId, onDelete: KeyAction.cascade)();

  // Reading information
  TextColumn get status =>
      text().withDefault(const Constant('notStarted'))();

  IntColumn get currentChapter =>
      integer().withDefault(const Constant(0))();

  // Internal timestamps
  DateTimeColumn get addedAt => dateTime()();

  DateTimeColumn get lastReadAt => dateTime().nullable()();

  // One progress record per book
  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {bookLocalId},
      ];
}
