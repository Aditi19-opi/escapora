import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/books_table.dart';

part 'books_dao.g.dart';

@DriftAccessor(tables: [Books])
class BooksDao extends DatabaseAccessor<AppDatabase> with _$BooksDaoMixin {
  BooksDao(super.db);

  Future<int> insertBook(BooksCompanion book) {
    return into(books).insert(book);
  }

  Future<List<Book>> getAllBooks() {
    return select(books).get();
  }

  Stream<List<Book>> watchAllBooks() {
    return select(books).watch();
  }

  Future<int> updateBookTitle(int localId, String newTitle) {
    return (update(books)..where((book) => book.localId.equals(localId))).write(
      BooksCompanion(
        title: Value(newTitle),
      ),
    );
  }

  Future<int> deleteBook(int localId) {
  return (delete(books)..where((book) => book.localId.equals(localId)))
      .go();
}
}
