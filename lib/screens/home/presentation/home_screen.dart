import 'package:flutter/material.dart';

import '../../../shared/theme/app_theme.dart';
import '../../../shared/widgets/app_search_bar.dart';
import 'widgets/app_empty_state.dart';
import 'widgets/continue_reading_section.dart';
import 'widgets/home_header.dart';
import 'widgets/recent_updates_section.dart';

const bool hasBooks = true;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
      extendBody:
          true, // Lets background run behind BottomNavigationBar if transparent/translucent
      body: AppAmbientBackground(
        child: Stack(
          children: [
            if (!hasBooks) ...[
              Positioned.fill(
                child: Opacity(
                  opacity: 0.32,
                  child: Image.asset(
                    'assets/images/empty_portal.png',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                ),
              ),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.0, 0.45, 1.0],
                      colors: [
                        Color(0xCC050507),
                        Color(0x66050507),
                        Color(0xF0050507),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final double minHeight =
                      (constraints.maxHeight - 24).clamp(0.0, double.infinity);

                  return SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: minHeight,
                      ),
                      child: ResponsiveContentContainer(
                        child: hasBooks
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  HomeHeader(hasBooks: hasBooks),
                                  AppSearchBar(
                                    hintText:
                                        'Search novels, authors, or sources...',
                                    horizontalPadding:
                                        AppLayout.horizontalPadding,
                                    verticalPadding: 8,
                                    onChanged: _handleSearchChanged,
                                  ),
                                  SizedBox(height: 10),
                                  ContinueReadingSection(searchQuery: _searchQuery,),
                                  SizedBox(height: 8),
                                  RecentUpdatesSection(searchQuery: _searchQuery,),
                                ],
                              )
                            : const IntrinsicHeight(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    HomeHeader(hasBooks: hasBooks),
                                    Expanded(
                                      child: Center(
                                        child: AppEmptyState(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
