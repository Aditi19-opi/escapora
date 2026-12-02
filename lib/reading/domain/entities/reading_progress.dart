enum BookStatus {
  notStarted,
  reading,
  completed,
}

class ReadingProgress {
  final String bookId;
  final String sourceId;

  final BookStatus status;
  final int currentChapter;

  final DateTime addedAt;
  final DateTime? lastReadAt;

  const ReadingProgress({
    required this.bookId,
    required this.sourceId,
    required this.status,
    required this.currentChapter,
    required this.addedAt,
    this.lastReadAt,
  });

  double progressFor(int? totalChapters) {
    if(totalChapters == null || totalChapters <= 0) {
      return 0;
    }
    return(currentChapter / totalChapters).clamp(0.0, 1.0);
  }
}
