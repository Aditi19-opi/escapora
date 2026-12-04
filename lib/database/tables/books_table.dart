import 'package:drift/drift.dart';

class Books extends Table {
  // Internal database ID
  IntColumn get localId => integer().autoIncrement()();

  // IDs provided by the extension system
  TextColumn get id => text()();
  TextColumn get sourceId => text()();

  // Book information
  TextColumn get title => text()();
  TextColumn get author => text()();
  TextColumn get coverUrl => text().nullable()();
  TextColumn get description => text().nullable()();

  // Stored as JSON text for now
  TextColumn get genresJson => text().withDefault(const Constant('[]'))();

  // Some extensions may not provide this information
  IntColumn get totalChapters => integer().nullable()();

  // When the book's metadata was last refreshed
  DateTimeColumn get lastFetchedAt => dateTime().nullable()();

  // The same source cannot provide duplicate book IDs
  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {sourceId, id},
      ];
}
