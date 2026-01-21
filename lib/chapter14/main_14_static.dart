import 'package:flutter/material.dart';
import 'book.dart';
import 'booktile.dart';
import 'book_details.dart';

void main() => runApp(const BooksAppStatic());

class BooksAppStatic extends StatelessWidget {
  const BooksAppStatic({super.key});

  @override
  Widget build(BuildContext context) {
    final staticBook = demoBooks14.first;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F0FF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      routes: {
        "/": (_) => BooksHomeStatic(book: staticBook),
        "/details": (_) => BookDetailsPage(book: staticBook),
      },
    );
  }
}

class BooksHomeStatic extends StatelessWidget {
  final Book book;
  const BooksHomeStatic({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Books Listing (Static Route)")),
      body: BookTile(
        book: book,
        onTap: () => Navigator.pushNamed(context, "/details"),
      ),
    );
  }
}