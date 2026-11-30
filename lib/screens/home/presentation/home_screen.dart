import 'package:flutter/material.dart';

import 'widgets/home_header.dart';
import '../../../shared/widgets/app_search_bar.dart';
import 'widgets/continue_reading_section.dart';
import 'widgets/recent_updates_section.dart';
import 'widgets/app_empty_state.dart';
// import '../../../shared/widgets/bottom_navigation.dart';

const bool hasBooks = true;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody:
          true, // Lets background image run behind BottomNavigationBar if transparent/translucent
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/empty_portal.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x330D0714),
                    Colors.transparent,
                    Color(0x550D0714),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          const HomeHeader(hasBooks: hasBooks),
                          if (hasBooks) ...[
                            const AppSearchBar(
                              hintText: 'Search novels, authors, or sources...',
                              showFilter: false,
                            ),
                            const ContinueReadingSection(),
                            const RecentUpdatesSection(),
                          ] else ...[
                            Expanded(
                              child: Center(
                                child: const AppEmptyState(),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      // bottomNavigationBar: const BottomNavigation(),
    );
  }
}
