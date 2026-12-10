import 'dart:convert';

import 'package:drift/drift.dart';
import '../../../database/app_database.dart' hide Book;
// import '../../../database/tables/books_table.dart';
// import '../../../database/tables/reading_progress_table.dart';

import '../../domain/entities/book.dart';
import '../../domain/entities/library_book.dart';
import '../../domain/repositories/book_repository.dart';

import '../mappers/library_book_mapper.dart';

class BookRepositoryImpl implements BookRepository {
  final AppDatabase database;

  BookRepositoryImpl(this.database);

  @override
  Stream<List<LibraryBook>> watchLibraryBooks() {
    return database.booksDao.watchBooksWithProgress().map((rows) {
      return rows.map((row) => row.toDomain()).toList();
    });
  }

  @override
  Future<void> saveBook(Book book) async {
    await database.transaction(() async {
      final existingBook = await database.booksDao.getBookBySource(
        sourceId: book.sourceId,
        bookId: book.id,
      );

      late int bookLocalId;

      if (existingBook == null) {
        bookLocalId = await database.booksDao.insertBook(
          BooksCompanion.insert(
            id: book.id,
            sourceId: book.sourceId,
            title: book.title,
            author: book.author,
            coverUrl: Value(book.coverUrl),
            description: Value(book.description),
            genresJson: Value(jsonEncode(book.genres)),
            totalChapters: Value(book.totalChapters),
          ),
        );
      } else {
        bookLocalId = existingBook.localId;

        await database.booksDao.updateBookMetadata(
          localId: bookLocalId,
          book: BooksCompanion(
            title: Value(book.title),
            author: Value(book.author),
            coverUrl: Value(book.coverUrl),
            description: Value(book.description),
            genresJson: Value(jsonEncode(book.genres)),
            totalChapters: Value(book.totalChapters),
          ),
        );
      }

      final existingProgress =
          await database.readingDao.getProgressForBook(bookLocalId);

      if (existingProgress == null) {
        await database.readingDao.insertReadingProgress(
          ReadingProgressCompanion.insert(
            bookLocalId: bookLocalId,
            addedAt: DateTime.now(),
          ),
        );
      }
    });
  }

  @override
  Future<void> removeBook({
    required String sourceId,
    required String bookId,
  }) async {
    await database.booksDao.deleteBookBySource(
      sourceId: sourceId,
      bookId: bookId,
    );
  }
}
