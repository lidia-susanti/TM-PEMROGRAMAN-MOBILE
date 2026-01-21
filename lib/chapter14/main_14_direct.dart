import 'package:flutter/material.dart';
import 'book.dart';
import 'booktile.dart';
import 'book_details.dart';

void main() {
  runApp(const BooksAppDirect());
}

class BooksAppDirect extends StatelessWidget {
  const BooksAppDirect({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F0FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      home: const BooksHomeDirect(),
    );
  }
}

class BooksHomeDirect extends StatelessWidget {
  const BooksHomeDirect({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Books Listing (Direct)")),
      body: ListView.builder(
        itemCount: demoBooks14.length,
        itemBuilder: (context, index) {
          final book = demoBooks14[index];

          return BookTile(
            book: book,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookDetailsPage(book: book),
                ),
              );
            },
          );
        },
      ),
    );
  }
}