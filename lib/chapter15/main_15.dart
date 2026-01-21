import 'package:flutter/material.dart';
import 'book.dart';
import 'booktile.dart';
import 'book_details.dart';
import 'page_not_found.dart';

void main() => runApp(const BooksApp15());

class BooksApp15 extends StatelessWidget {
  const BooksApp15({super.key});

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

      // ✅ route awal
      initialRoute: '/',

      // ✅ route statis (home)
      routes: {
        '/': (_) => const BooksHome15(),
      },

      // ✅ route dinamis (details)
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final book = settings.arguments as Book;
          return MaterialPageRoute(
            builder: (_) => BookDetailsPage(book: book),
            settings: settings,
          );
        }
        return null;
      },

      // ✅ kalau route tidak ada → ke PageNotFound
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => PageNotFound(routeName: settings.name ?? ''),
        );
      },
    );
  }
}

class BooksHome15 extends StatelessWidget {
  const BooksHome15({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Books Listing (Chapter 15)")),
      body: ListView.builder(
        itemCount: demoBooks15.length,
        itemBuilder: (context, index) {
          final book = demoBooks15[index];

          return BookTile(
            book: book,
            onTap: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: book,
              );
            },
          );
        },
      ),
    );
  }
}