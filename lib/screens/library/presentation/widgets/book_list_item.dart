import 'package:flutter/material.dart';

import '../../data/models/book.dart';

class BookListItem extends StatelessWidget {
  final Book book;

  const BookListItem({
    super.key,
    required this.book,
  });

  String _getLastReadLabel() {
    if (book.lastReadAt == null) {
      return 'Not read yet';
    }

    final difference = DateTime.now().difference(book.lastReadAt!);

    if (difference.inDays == 0) {
      return 'Last read: Today';
    }

    if (difference.inDays == 1) {
      return 'Last read: Yesterday';
    }

    return 'Last read: ${difference.inDays} days ago';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF160D1D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF38243F),
          width: 0.9,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCover(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFF5E7F4),
                          fontSize: 15,
                          height: 1.05,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    _buildMoreButton(),
                  ],
                ),
                // const SizedBox(height: 4),
                Text(
                  book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFBBA3C3),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),
                _buildStatus(),
                const SizedBox(height: 12),
                _buildProgress(),
                const SizedBox(height: 9),
                Text(
                  _getLastReadLabel(),
                  style: const TextStyle(
                    color: Color(0xFF9D829F),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCover() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(9),
      child: SizedBox(
        width: 92,
        height: 126,
        child: book.coverUrl != null
            ? Image.network(
                book.coverUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _buildCoverPlaceholder();
                },
              )
            : _buildCoverPlaceholder(),
      ),
    );
  }

  Widget _buildCoverPlaceholder() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF673D72),
            Color(0xFF24132F),
            Color(0xFF100817),
          ],
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.auto_stories_rounded,
          color: Color(0xFFDDA8E8),
          size: 30,
        ),
      ),
    );
  }

  Widget _buildStatus() {
    final String label;
    final Color color;

    switch (book.status) {
      case BookStatus.reading:
        label = 'Reading';
        color = const Color(0xFFB77AE0);
        break;

      case BookStatus.completed:
        label = 'Completed';
        color = const Color(0xFF78C9A3);
        break;

      case BookStatus.notStarted:
        label = 'Not Started';
        color = const Color(0xFFC5A4D2);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildProgress() {
    final double progress = book.progress;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${book.currentChapter} of ${book.totalChapters} chapters',
              style: const TextStyle(
                color: Color(0xFFBBA3C3),
                fontSize: 10,
              ),
            ),
            Text(
              '${(progress * 100).round()}%',
              style: const TextStyle(
                color: Color(0xFFDDA8E8),
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 5,
            backgroundColor: const Color(0xFF38243F),
            valueColor: const AlwaysStoppedAnimation<Color>(
              Color(0xFFDDA8E8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoreButton() {
    return IconButton(
      onPressed: () {
        // We'll implement the book menu next.
      },
      style: IconButton.styleFrom(
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: const Size(24, 24),
        padding: EdgeInsets.zero,
      ),
      constraints: const BoxConstraints(
        minWidth: 24,
        minHeight: 24,
      ),
      padding: EdgeInsets.zero,
      icon: const Icon(
        Icons.arrow_forward_ios_rounded,
        color: Color(0xFFBBA3C3),
        size: 12,
      ),
    );
  }
}
