import '../../domain/entities/book.dart' as domain;
import '../../../database/app_database.dart' as db;
import 'dart:convert';

extension BookMapper on db.Book {
  domain.Book toDomain() {
    return domain.Book(
      id: id,
      sourceId: sourceId,
      title: title,
      author: author,
      coverUrl: coverUrl,
      description: description,
      genres: _decodeGenres(genresJson),
      totalChapters: totalChapters,
    );
  }
}

List<String> _decodeGenres(String value) {
  try {
    final decoded = jsonDecode(value);
    if (decoded is List) {
      return decoded.whereType<String>().toList();
    }
  } catch (_) {
    // Return an empty list if the stored JSON is invalid.
  }
  return [];
}
