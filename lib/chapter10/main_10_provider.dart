import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'booklisting.dart';
import 'themes_notifier.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemesNotifier(),
      child: const BooksProviderApp(),
    ),
  );
}

class BooksProviderApp extends StatelessWidget {
  const BooksProviderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = context.watch<ThemesNotifier>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeNotifier.currentTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Provider Theme Manager"),
          actions: [
            IconButton(
              icon: const Icon(Icons.all_inclusive), // ∞ seperti di buku
              onPressed: () {
                themeNotifier.changeTheme(
                  themeNotifier.current == AppThemes.light
                      ? AppThemes.dark
                      : AppThemes.light,
                );
              },
            ),
          ],
        ),
        body: const BookListing(),
      ),
    );
  }
}
