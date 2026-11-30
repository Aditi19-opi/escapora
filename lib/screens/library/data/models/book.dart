
enum BookStatus {
  notStarted,
  reading,
  completed,
}

class Book {
  final String id;
  final String title;
  final String author;
  final String? coverUrl;

  final BookStatus status;

  final int currentChapter;
  final int totalChapters;

  final DateTime addedAt;
  final DateTime? lastReadAt;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    this.coverUrl,
    required this.status,
    required this.currentChapter,
    required this.totalChapters,
    required this.addedAt,
    this.lastReadAt,
  });

  double get progress {
    if (totalChapters <= 0) {
      return 0;
    }

    return currentChapter / totalChapters;
  }
}
