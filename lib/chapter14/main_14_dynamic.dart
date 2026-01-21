import 'package:flutter/material.dart';
import 'book.dart';
import 'booktile.dart';
import 'book_details.dart';

void main() => runApp(const BooksAppDynamic());

class BooksAppDynamic extends StatelessWidget {
  const BooksAppDynamic({super.key});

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
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          return MaterialPageRoute(builder: (_) => const BooksHomeDynamic());
        }

        if (settings.name == "/details") {
          final book = settings.arguments as Book;
          return MaterialPageRoute(builder: (_) => BookDetailsPage(book: book));
        }

        return null;
      },
    );
  }
}

class BooksHomeDynamic extends StatelessWidget {
  const BooksHomeDynamic({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Books Listing (Dynamic Route)")),
      body: ListView.builder(
        itemCount: demoBooks14.length,
        itemBuilder: (context, index) {
          final book = demoBooks14[index];

          return BookTile(
            book: book,
            onTap: () {
              Navigator.pushNamed(
                context,
                "/details",
                arguments: book,
              );
            },
          );
        },
      ),
    );
  }
}