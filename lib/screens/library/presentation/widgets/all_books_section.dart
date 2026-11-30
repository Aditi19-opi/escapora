import 'package:flutter/material.dart';

import '../../data/sample_book.dart';
import '../../data/models/book.dart';
import 'book_list_item.dart';

enum BookSortOption {
  recentlyAdded,
  oldestAdded,
  recentlyRead,
}

class AllBooksSection extends StatefulWidget {
  const AllBooksSection({super.key});

  @override
  State<AllBooksSection> createState() => _AllBooksSectionState();
}

class _AllBooksSectionState extends State<AllBooksSection> {
  BookSortOption selectedSort = BookSortOption.recentlyAdded;

  List<Book> get sortedBooks {
    final books = List<Book>.from(sampleBooks);

    switch (selectedSort) {
      case BookSortOption.recentlyAdded:
        books.sort((a, b) => b.addedAt.compareTo(a.addedAt));
        break;

      case BookSortOption.oldestAdded:
        books.sort((a, b) => a.addedAt.compareTo(b.addedAt));
        break;

      case BookSortOption.recentlyRead:
        books.sort((a, b) {
          if (a.lastReadAt == null) return 1;
          if (b.lastReadAt == null) return -1;

          return b.lastReadAt!.compareTo(a.lastReadAt!);
        });
        break;
    }

    return books;
  }

  String get sortLabel {
    switch (selectedSort) {
      case BookSortOption.recentlyAdded:
        return 'Recently Added';
      case BookSortOption.oldestAdded:
        return 'Oldest Added';
      case BookSortOption.recentlyRead:
        return 'Recently Read';
    }
  }

  void _changeSort(BookSortOption option) {
    setState(() {
      selectedSort = option;
    });
  }

  @override
  Widget build(BuildContext context) {
    final books = sortedBooks;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Books',
                style: TextStyle(
                  color: Color(0xFFF5E7F4),
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                ),
              ),
              PopupMenuButton<BookSortOption>(
                initialValue: selectedSort,
                onSelected: _changeSort,
                color: const Color(0xFF241729),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(
                    color: Color(0xFF49334F),
                  ),
                ),
                itemBuilder: (context) => [
                  _buildSortItem(
                    BookSortOption.recentlyAdded,
                    'Recently Added',
                  ),
                  _buildSortItem(
                    BookSortOption.oldestAdded,
                    'Oldest Added',
                  ),
                  _buildSortItem(
                    BookSortOption.recentlyRead,
                    'Recently Read',
                  ),
                ],
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      sortLabel,
                      style: const TextStyle(
                        color: Color(0xFFDDA8E8),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 5),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Color(0xFFDDA8E8),
                      size: 19,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            itemCount: books.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return BookListItem(book: books[index]);
            },
          ),
        ],
      ),
    );
  }

  PopupMenuItem<BookSortOption> _buildSortItem(
    BookSortOption option,
    String label,
  ) {
    return PopupMenuItem<BookSortOption>(
      value: option,
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFF5E7F4),
          fontSize: 13,
        ),
      ),
    );
  }
}
