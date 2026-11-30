
import './models/book.dart';

final List<Book> sampleBooks = [
  Book(
    id: '1',
    title: 'The Moonlit Kingdom',
    author: 'A. Writer',
    status: BookStatus.reading,
    currentChapter: 12,
    totalChapters: 40,
    addedAt: DateTime(2026, 11, 20),
    lastReadAt: DateTime(2026, 11, 27),
  ),

  Book(
    id: '2',
    title: 'The Forgotten Forest',
    author: 'M. Rivers',
    status: BookStatus.notStarted,
    currentChapter: 0,
    totalChapters: 32,
    addedAt: DateTime(2026, 11, 25),
    lastReadAt: null,
  ),

  Book(
    id: '3',
    title: 'Shadows of Eternity',
    author: 'L. Morgan',
    status: BookStatus.completed,
    currentChapter: 28,
    totalChapters: 28,
    addedAt: DateTime(2026, 11, 10),
    lastReadAt: DateTime(2026, 11, 26),
  ),

  Book(
    id: '4',
    title: 'A Kingdom of Ash',
    author: 'E. Blackwood',
    status: BookStatus.reading,
    currentChapter: 8,
    totalChapters: 36,
    addedAt: DateTime(2026, 11, 27),
    lastReadAt: DateTime(2026, 11, 28),
  ),

  Book(
    id: '5',
    title: 'Whispers in the Dark',
    author: 'N. Vale',
    status: BookStatus.notStarted,
    currentChapter: 0,
    totalChapters: 24,
    addedAt: DateTime(2026, 11, 15),
    lastReadAt: null,
  ),
];
