import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../data/models/book.dart';
import '../../data/sample_book.dart';
import 'book_list_item.dart';

enum BookSortOption {
  recentlyAdded,
  oldestAdded,
  recentlyRead,
}

class AllBooksSection extends StatefulWidget {
  final String searchQuery;

  const AllBooksSection({
    super.key,
    this.searchQuery = '',
  });

  @override
  State<AllBooksSection> createState() => _AllBooksSectionState();
}

class _AllBooksSectionState extends State<AllBooksSection> {
  BookSortOption selectedSort = BookSortOption.recentlyAdded;

  List<Book> get sortedBooks {
    final query = widget.searchQuery.trim().toLowerCase();

    final books = sampleBooks.where((book) {
      final title = book.title.toLowerCase();
      final author = book.author.toLowerCase();

      return title.contains(query) || author.contains(query);
    }).toList();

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
      padding: const EdgeInsets.symmetric(
        horizontal: AppLayout.horizontalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text(
                    'All Books',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2.5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.borderSubtle),
                    ),
                    child: Text(
                      '${books.length}',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              PopupMenuButton<BookSortOption>(
                initialValue: selectedSort,
                onSelected: _changeSort,
                color: AppColors.surfaceElevated,
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(
                    color: AppColors.borderMedium,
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
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceInput,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.borderSubtle,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.sort_rounded,
                        color: AppColors.accentBright,
                        size: 15,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        sortLabel,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: AppColors.accentBright,
                        size: 17,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (books.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 35),
                child: Text(
                  widget.searchQuery.trim().isEmpty
                      ? 'Your library is empty.'
                      : 'No books found.',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 640) {
                  return _buildTwoColumnGrid(books);
                }

                return ListView.separated(
                  itemCount: books.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return BookListItem(book: books[index]);
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildTwoColumnGrid(List<Book> books) {
    final rows = <Widget>[];
    for (int i = 0; i < books.length; i += 2) {
      final hasSecond = i + 1 < books.length;
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: i + 2 < books.length ? 12 : 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: BookListItem(book: books[i])),
              const SizedBox(width: 12),
              Expanded(
                child: hasSecond
                    ? BookListItem(book: books[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }

  PopupMenuItem<BookSortOption> _buildSortItem(
    BookSortOption option,
    String label,
  ) {
    final isSelected = selectedSort == option;

    return PopupMenuItem<BookSortOption>(
      value: option,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color:
                  isSelected ? AppColors.accentBright : AppColors.textPrimary,
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          if (isSelected) ...[
            const SizedBox(width: 12),
            const Icon(
              Icons.check_rounded,
              size: 16,
              color: AppColors.accentBright,
            ),
          ],
        ],
      ),
    );
  }
}
