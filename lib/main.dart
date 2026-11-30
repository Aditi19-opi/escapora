import 'package:flutter/material.dart';
import 'package:novel_reader/screens/main_screen.dart';

void main() {
  runApp(const NovelReaderApp());
}

class NovelReaderApp extends StatelessWidget {
  const NovelReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0714),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD77BE8),
          brightness: Brightness.dark,
        ),
      ),
      home: const MainScreen(),
    );
  }
}
