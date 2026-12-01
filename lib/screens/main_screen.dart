
import 'package:flutter/material.dart';
import 'package:novel_reader/screens/source/presentation/source_screen.dart';

import 'home/presentation/home_screen.dart';
import 'library/presentation/library_screen.dart';

import '../shared/widgets/bottom_navigation.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    LibraryScreen(),
    SourceScreen(),
    Center(child: Text('Stats')),
  ];

  void onNavigationItemSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigation(
        selectedIndex: selectedIndex,
        onItemSelected: onNavigationItemSelected,
      ),
    );
  }
}
