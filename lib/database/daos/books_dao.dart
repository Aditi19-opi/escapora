import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/books_table.dart';
import '../tables/reading_progress_table.dart';
import 'package:novel_reader/books/data/models/book_with_progress_row.dart';
part 'books_dao.g.dart';

@DriftAccessor(tables: [Books, ReadingProgress])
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
    return (delete(books)..where((book) => book.localId.equals(localId))).go();
  }

  Future<int> deleteBookBySource({
    required String sourceId,
    required String bookId,
  }) {
    return (delete(books)
          ..where(
            (book) => book.sourceId.equals(sourceId) & book.id.equals(bookId),
          ))
        .go();
  }

  Future<List<BookWithProgressRow>> getBooksWithProgress() async {
    final results = await select(books).join([
      innerJoin(
        readingProgress,
        readingProgress.bookLocalId.equalsExp(books.localId),
      ),
    ]).get();

    return results.map((result) {
      return BookWithProgressRow(
        book: result.readTable(books),
        progress: result.readTable(readingProgress),
      );
    }).toList();
  }

  Stream<List<BookWithProgressRow>> watchBooksWithProgress() {
    final query = select(books).join([
      innerJoin(
        readingProgress,
        readingProgress.bookLocalId.equalsExp(books.localId),
      ),
    ]);

    return query.watch().map((results) {
      return results.map((result) {
        return BookWithProgressRow(
          book: result.readTable(books),
          progress: result.readTable(readingProgress),
        );
      }).toList();
    });
  }

  Future<void> testJoinedQuery() async {
    final results = await getBooksWithProgress();

    for (final result in results) {
      final book = result.book;
      final progress = result.progress;

      print('Book: ${book.title}');
      print('Chapter: ${progress.currentChapter}');
    }
  }

  Future<Book?> getBookBySource({
    required String sourceId,
    required String bookId,
  }) {
    return (select(books)
          ..where(
            (book) => book.sourceId.equals(sourceId) & book.id.equals(bookId),
          ))
        .getSingleOrNull();
  }

  Future<int> updateBookMetadata({
    required int localId,
    required BooksCompanion book,
  }) {
    return (update(books)..where((row) => row.localId.equals(localId)))
        .write(book);
  }

  Future<ReadingProgressData?> getProgressForBook(int bookLocalId) {
    return (select(readingProgress)
          ..where((progress) => progress.bookLocalId.equals(bookLocalId)))
        .getSingleOrNull();
  }
}
