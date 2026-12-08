import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../database/app_database.dart';

class DatabaseBooksTest extends StatelessWidget {
  const DatabaseBooksTest({super.key});

  @override
  Widget build(BuildContext context) {
    final database = context.read<AppDatabase>();

    return StreamBuilder(
      stream: database.booksDao.watchAllBooks(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        }

        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }

        final books = snapshot.data ?? [];

        if (books.isEmpty) {
          return const Text('No books in database');
        }

        return Column(
          children: books.map((book) {
            return ListTile(
              title: Text(book.title),
              subtitle: Text(book.author),
            );
          }).toList(),
        );
      },
    );
  }
}
