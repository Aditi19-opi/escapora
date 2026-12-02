
class ReadingSession {
  final String id;

  final String bookId;
  final String sourceId;

  final DateTime startedAt;
  final DateTime? endedAt;


  const ReadingSession({
    required this.id,
    required this.bookId,
    required this.sourceId,
    required this.startedAt,
    this.endedAt,
  });

  Duration get duration {
    if (endedAt == null) {
      return Duration.zero;
    }

    return endedAt!.difference(startedAt);
  }

  bool get isActive => endedAt == null;
}

