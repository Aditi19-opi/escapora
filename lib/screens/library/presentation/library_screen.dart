import 'package:flutter/material.dart';
import 'package:novel_reader/screens/library/presentation/widgets/all_books_section.dart';
import 'package:novel_reader/shared/widgets/screen_header.dart';
// import 'widgets/library_header.dart';
// import '../../../shared/widgets/app_search_bar.dart';
// import '../../../shared/widgets/bottom_navigation.dart';
import 'widgets/library_actions.dart';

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
            // const LibraryHeader(),
            const ScreenHeader(title: 'Library', subtitle: 'Your personal collection of stories.'),
            const SizedBox(
              height: 10,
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
