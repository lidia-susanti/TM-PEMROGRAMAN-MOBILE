import 'package:flutter/material.dart';
import 'themes.dart';
import 'db/theme_prefs.dart';
import '../chapter10/booklisting.dart';

void main() {
  final db = MyDatabase();
  runApp(BooksDBApp(db: db));
}

class BooksDBApp extends StatelessWidget {
  final MyDatabase db;
  const BooksDBApp({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<ThemePref>(
      stream: db.watchTheme(),
      builder: (context, snapshot) {
        final themeId = snapshot.data?.themeId ?? AppThemes.light.index;

        final themeData = themeId == AppThemes.dark.index
            ? AppTheme.darkTheme
            : AppTheme.lightTheme;

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeData,
          home: Home(db: db),
        );
      },
    );
  }
}

class Home extends StatelessWidget {
  final MyDatabase db;
  const Home({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Books Listing"),
        actions: [
          IconButton(
            icon: const Icon(Icons.all_inclusive),
            onPressed: () {
              db.setTheme(isDark ? AppThemes.light : AppThemes.dark);
            },
          ),
        ],
      ),
      body: const BookListing(),
    );
  }
}