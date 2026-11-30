import 'dart:ui';

import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const BottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final List<Map<String, dynamic>> navigationItems = const [
    {
      'label': 'Home',
      'icon': Icons.home_outlined,
      'activeIcon': Icons.home_rounded,
    },
    {
      'label': 'Library',
      'icon': Icons.menu_book_outlined,
      'activeIcon': Icons.menu_book_rounded,
    },
    {
      'label': 'Sources',
      'icon': Icons.layers_outlined,
      'activeIcon': Icons.layers_rounded,
    },
    {
      'label': 'Stats',
      'icon': Icons.stacked_bar_chart,
      'activeIcon': Icons.stacked_bar_chart,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(2, 0, 2, 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 18,
              sigmaY: 18,
            ),
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xDD100817),
                borderRadius: BorderRadius.circular(28),
                border: const Border(
                  top: BorderSide(
                    color: Color.fromARGB(255, 63, 35, 67),
                    width: 0.8,
                  ),
                ),
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth =
                      constraints.maxWidth / navigationItems.length;

                  const indicatorWidth = 60.0;
                  const indicatorHeight = 50.0;

                  final indicatorLeft = (itemWidth * selectedIndex) +
                      (itemWidth - indicatorWidth) / 2;

                  return Stack(
                    children: [
                      // SLIDING INDICATOR
                      AnimatedPositioned(
                        duration: const Duration(milliseconds: 450),
                        curve: Curves.easeInOutCubic,
                        left: indicatorLeft,
                        top: 8,
                        width: indicatorWidth,
                        height: indicatorHeight,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF48234F),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFF784781).withOpacity(0.65),
                              width: 0.7,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    const Color(0xFFD75BEF).withOpacity(0.25),
                                blurRadius: 20,
                                spreadRadius: 1,
                              ),
                              BoxShadow(
                                color:
                                    const Color(0xFFD75BEF).withOpacity(0.12),
                                blurRadius: 35,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // NAVIGATION ITEMS
                      Row(
                        children: List.generate(
                          navigationItems.length,
                          (index) {
                            final item = navigationItems[index];
                            final isSelected = selectedIndex == index;

                            return Expanded(
                              child: GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  if (selectedIndex == index) return;

                                  onItemSelected(index);
                                },
                                child: SizedBox(
                                  height: 70,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AnimatedSwitcher(
                                        duration: const Duration(
                                          milliseconds: 250,
                                        ),
                                        switchInCurve: Curves.easeOut,
                                        switchOutCurve: Curves.easeIn,
                                        child: Icon(
                                          isSelected
                                              ? item['activeIcon']
                                              : item['icon'],
                                          key: ValueKey(
                                            '${item['label']}_$isSelected',
                                          ),
                                          size: 24,
                                          color: isSelected
                                              ? const Color(0xFFFFB8FF)
                                              : const Color(0xFFC7AFCB),
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      AnimatedDefaultTextStyle(
                                        duration: const Duration(
                                          milliseconds: 250,
                                        ),
                                        curve: Curves.easeInOut,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                          color: isSelected
                                              ? const Color(0xFFFFB8FF)
                                              : const Color(0xFFC7AFCB),
                                        ),
                                        child: Text(item['label']),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
