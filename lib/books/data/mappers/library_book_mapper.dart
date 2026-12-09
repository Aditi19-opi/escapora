import '../models/book_with_progress_row.dart';

import '../../domain/entities/library_book.dart' as domain;

import 'book_mapper.dart';
import 'reading_progress_mapper.dart';

extension LibraryBookMapper on BookWithProgressRow {
  domain.LibraryBook toDomain() {
    return domain.LibraryBook(
      book: book.toDomain(),
      progress: progress.toDomain(),
    );
  }
}