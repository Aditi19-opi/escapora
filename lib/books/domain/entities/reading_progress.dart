
enum BookStatus {
  notStarted,
  reading,
  completed,
}

class ReadingProgress {
  final BookStatus status;
  final int currentChapter;
  final DateTime addedAt;
  final DateTime? lastReadAt;

  const ReadingProgress({
    required this.status,
    required this.currentChapter,
    required this.addedAt,
    this.lastReadAt,
  });
}
