
class Book {
  final String id;
  final String sourceId;

  final String title;
  final String author;
  final String? coverUrl;
  final String? description;
  final List<String> genres;

  final int? totalChapters;

  const Book({
    required this.id,
    required this.sourceId,
    required this.title,
    required this.author,
    this.coverUrl,
    this.description,
    this.genres = const [],
    this.totalChapters,
  });

  // A book's identity includes its source.
  String get uniqueKey => '$sourceId:$id';
}
