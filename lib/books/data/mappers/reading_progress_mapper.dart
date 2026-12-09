import '../../../database/app_database.dart' as db;
import '../../domain/entities/reading_progress.dart' as domain;

extension ReadingProgressMapper on db.ReadingProgressData {
  domain.ReadingProgress toDomain() {
    return domain.ReadingProgress(
      status: _decodeStatus(status),
      currentChapter: currentChapter,
      addedAt: addedAt,
      lastReadAt: lastReadAt,
    );
  }
}

domain.BookStatus _decodeStatus(String value) {
  return domain.BookStatus.values.firstWhere(
    (status) => status.name == value,
    orElse: () => domain.BookStatus.notStarted,
  );
}