import '../../../database/app_database.dart' as db;

class BookWithProgressRow {
  final db.Book book;
  final db.ReadingProgressData progress;

  const BookWithProgressRow({
    required this.book,
    required this.progress,
  });
}