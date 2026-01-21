import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'themes.dart';
import '../chapter10/booklisting.dart';

void main() => runApp(const BooksApp());

class BooksApp extends StatefulWidget {
  const BooksApp({super.key});

  @override
  State<BooksApp> createState() => _BooksAppState();
}

class _BooksAppState extends State<BooksApp> {
  AppThemes currentTheme = AppThemes.light;

  @override
  void initState() {
    super.initState();
    loadActiveTheme();
  }

  Future<void> loadActiveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeId = prefs.getInt('theme_id') ?? AppThemes.light.index;

    setState(() {
      currentTheme = AppThemes.values[themeId];
    });
  }

  Future<void> switchTheme() async {
    setState(() {
      currentTheme =
          currentTheme == AppThemes.light ? AppThemes.dark : AppThemes.light;
    });

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('theme_id', currentTheme.index);
  }

  @override
  Widget build(BuildContext context) {
    final themeData = currentTheme == AppThemes.light
        ? AppTheme.lightTheme
        : AppTheme.darkTheme;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeData,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Books Listing"),
          actions: [
            IconButton(
              icon: const Icon(Icons.all_inclusive),
              onPressed: switchTheme,
            ),
          ],
        ),
        body: const BookListing(),
      ),
    );
  }
}