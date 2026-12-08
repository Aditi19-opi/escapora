// import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:novel_reader/database/app_database.dart';
import 'package:novel_reader/screens/main_screen.dart';
import 'package:novel_reader/shared/theme/app_theme.dart';

void main() {
  runApp(
    Provider<AppDatabase>(
      lazy: false,
      create: (_) {
        try {
          debugPrint('Creating AppDatabase...');

          final database = AppDatabase();

          debugPrint('AppDatabase created successfully!');

          return database;
        } catch (error, stackTrace) {
          debugPrint('APP DATABASE CREATION FAILED: $error');
          debugPrintStack(stackTrace: stackTrace);

          rethrow;
        }
      },
      dispose: (_, database) => database.close(),
      child: const NovelReaderApp(),
    ),
  );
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
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          brightness: Brightness.dark,
          surface: AppColors.surface,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceElevated,
          contentTextStyle: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 13,
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.borderMedium),
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}
