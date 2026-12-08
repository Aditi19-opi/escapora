import '../entities/book.dart';
import '../entities/library_book.dart';

abstract class BookRepository {
  Stream<List<LibraryBook>> watchLibraryBooks();

  Future<void> saveBook(Book book);

  Future<void> removeBook({
    required String sourceId,
    required String bookId,
  });
}