import 'package:flutter/material.dart';
import 'package:novel_reader/screens/library/presentation/widgets/all_books_section.dart';
import 'package:novel_reader/shared/theme/app_theme.dart';
import 'package:novel_reader/shared/widgets/screen_header.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppAmbientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 28),
            child: ResponsiveContentContainer(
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
                  const SizedBox(height: AppLayout.sectionSpacing),
                   AllBooksSection(searchQuery: _searchQuery,),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
