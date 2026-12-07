import 'package:flutter/material.dart';
import 'package:novel_reader/database/app_database.dart';
import 'package:novel_reader/screens/library/presentation/widgets/all_books_section.dart';
import 'package:novel_reader/shared/theme/app_theme.dart';
import 'package:novel_reader/shared/widgets/screen_header.dart';
import 'package:provider/provider.dart';
import 'widgets/library_actions.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  void _handleAppTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add book options will be implemented next.'),
      ),
    );
  }

  String _searchQuery = '';

  void _handleSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  // temprorary function
  Future<void> _testDatabaseInsert() async {
    try {
      debugPrint('Test button clicked');

      final database = context.read<AppDatabase>();

      debugPrint('Database instance retrieved');

      final localId = await database.booksDao.insertBook(
        BooksCompanion.insert(
          id: 'test_book_${DateTime.now().microsecondsSinceEpoch}',
          sourceId: 'test_source',
          title: 'Fourth Wing',
          author: 'Rebecca Yarros',
        ),
      );

      debugPrint('Book inserted with ID: $localId');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Book inserted successfully! ID: $localId'),
        ),
      );
    } catch (error, stackTrace) {
      debugPrint('Database error: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Database error: $error'),
        ),
      );
    }
  }

  Future<void> _testDatabaseRead() async {
    final database = context.read<AppDatabase>();
    final books = await database.booksDao.getALlBooks();
    for (final book in books) {
      debugPrint('Title: ${book.title}');
      debugPrint('Author: ${book.author}');
      debugPrint('Source: ${book.sourceId}');
    }
  }

  Future<void> _testDatabaseUpdate() async {
    final database = context.read<AppDatabase>();
    final updatedRows =
        await database.booksDao.updateBookTitle(1, 'Fourth wing - updated');

    debugPrint('Updated rows: $updatedRows');

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Updated $updatedRows book(s)'),
      ),
    );
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppAmbientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ScreenHeader(
                  title: 'Library',
                  subtitle: 'Your personal collection of stories.',
                ),
                const SizedBox(height: 14),
                LibraryActions(
                  onAddTap: () => _handleAppTap(context),
                  onSearchChanged: _handleSearchChanged,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ElevatedButton(
                    onPressed: _testDatabaseUpdate,
                    child: const Text('Test Database update'),
                  ),
                ),
                const SizedBox(height: AppLayout.sectionSpacing),
                AllBooksSection(
                  searchQuery: _searchQuery,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
