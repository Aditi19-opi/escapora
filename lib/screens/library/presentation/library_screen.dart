import 'package:flutter/material.dart';
import 'package:novel_reader/screens/library/presentation/widgets/all_books_section.dart';

import 'widgets/library_header.dart';
import '../../../shared/widgets/app_search_bar.dart';
import '../../../shared/widgets/bottom_navigation.dart';
import 'widgets/library_actions.dart';
import 'widgets/library_filter_tabs.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  void _handleAppTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add book options will be implemented next.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF08030B),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const LibraryHeader(),
            const SizedBox(
              height: 8,
            ),
            LibraryActions(onAddTap: () => _handleAppTap(context)),
            const SizedBox(
              height: 18,
            ),
            const AllBooksSection()
          ],
        ),
      )),
      // bottomNavigationBar: const BottomNavigation(),
    );
  }
}
