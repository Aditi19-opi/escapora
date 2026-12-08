import 'book.dart';
import 'reading_progress.dart';

class LibraryBook {
  final Book book;
  final ReadingProgress progress;

  const LibraryBook({
    required this.book,
    required this.progress,
  });
}
